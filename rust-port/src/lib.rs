use std::collections::HashMap;
use std::ffi::c_char;
use serde::{Deserialize, Serialize};
use thiserror::Error;

#[derive(Debug, Error)]
pub enum ParseError {
    #[error("tag is missing a name: {0}")]
    MissingTagName(String),
}

#[derive(Debug, Clone, PartialEq)]
pub enum Command {
    Label(String),
    Text(String),
    Tag { name: String, attrs: HashMap<String, String> },
    Comment,
}

#[derive(Debug, Clone, Default)]
pub struct Scenario {
    pub commands: Vec<Command>,
    pub labels: HashMap<String, usize>,
}

#[derive(Debug, Clone, Default, Serialize, Deserialize)]
pub struct GameState {
    pub variables: HashMap<String, i64>,
    pub string_variables: HashMap<String, String>,
    pub pc: usize,
    pub waiting_for_input: bool,
    conditional_stack: Vec<ConditionalFrame>,
}

#[derive(Debug, Clone, Default, Serialize, Deserialize)]
struct ConditionalFrame {
    parent_active: bool,
    branch_taken: bool,
    active: bool,
}

impl GameState {
    pub fn variable(&self, name: &str) -> i64 {
        self.variables.get(name).copied().unwrap_or_default()
    }

    pub fn set_variable(&mut self, name: &str, value: i64) {
        self.variables.insert(name.to_string(), value);
    }

    pub fn save_json(&self) -> Result<String, serde_json::Error> {
        serde_json::to_string(self)
    }

    pub fn load_json(source: &str) -> Result<Self, serde_json::Error> {
        serde_json::from_str(source)
    }

    pub fn run_until_input(&mut self, scenario: &Scenario, max_steps: usize) -> StepOutput {
        self.waiting_for_input = false;
        let mut combined = StepOutput::default();
        for _ in 0..max_steps {
            let output = execute_step(scenario, self);
            combined.text.extend(output.text);
            combined.events.extend(output.events);
            combined.jumped_to = output.jumped_to.or(combined.jumped_to);
            combined.stopped = output.stopped;
            if self.waiting_for_input || output.stopped { break; }
        }
        combined
    }
}

#[derive(Debug, Clone, Default)]
pub struct StepOutput {
    pub text: Vec<String>,
    pub events: Vec<UiEvent>,
    pub jumped_to: Option<String>,
    pub stopped: bool,
}

#[derive(Debug, Clone, PartialEq)]
pub enum UiEvent {
    ClearMessage,
    ShowImage { layer: String, storage: String },
    HideImage { layer: String },
    ShowCharacter { name: String, storage: String },
    HideCharacter { name: String },
    Button { label: String, storage: Option<String>, target: Option<String> },
}

pub fn execute_step(scenario: &Scenario, state: &mut GameState) -> StepOutput {
    let mut output = StepOutput::default();
    let Some(command) = scenario.commands.get(state.pc) else {
        output.stopped = true;
        return output;
    };

    state.pc += 1;
    match command {
        Command::Tag { name, attrs } if name == "if" => {
            let parent_active = state.conditional_stack.iter().all(|frame| frame.active);
            let condition = attrs.get("exp").is_some_and(|expression| evaluate_condition(expression, state));
            state.conditional_stack.push(ConditionalFrame {
                parent_active,
                branch_taken: parent_active && condition,
                active: parent_active && condition,
            });
        }
        Command::Tag { name, attrs } if name == "elsif" => {
            let condition = attrs.get("exp").is_some_and(|expression| evaluate_condition(expression, state));
            let Some(frame) = state.conditional_stack.last_mut() else { return output };
            frame.active = frame.parent_active && !frame.branch_taken && condition;
            if frame.active { frame.branch_taken = true; }
        }
        Command::Tag { name, .. } if name == "else" => {
            let Some(frame) = state.conditional_stack.last_mut() else { return output };
            frame.active = frame.parent_active && !frame.branch_taken;
            frame.branch_taken = true;
        }
        Command::Tag { name, .. } if name == "endif" => {
            state.conditional_stack.pop();
        }
        _ if !state.conditional_stack.iter().all(|frame| frame.active) => {}
        Command::Text(value) => {
            output.text.push(render_text(value, state));
            state.waiting_for_input = true;
        }
        Command::Tag { name, .. } if name == "cm" => output.events.push(UiEvent::ClearMessage),
        Command::Tag { name, attrs } if name == "image" || name == "img" => {
            let layer = attrs.get("layer").cloned().unwrap_or_else(|| "base".to_string());
            let storage = attrs.get("storage").cloned().unwrap_or_default();
            output.events.push(UiEvent::ShowImage { layer, storage });
        }
        Command::Tag { name, attrs } if name == "freeimage" => {
            let layer = attrs.get("layer").cloned().unwrap_or_else(|| "base".to_string());
            output.events.push(UiEvent::HideImage { layer });
        }
        Command::Tag { name, attrs } if name == "chara_show" => {
            let character = attrs.get("name").cloned().unwrap_or_default();
            let storage = attrs.get("storage").cloned().unwrap_or_default();
            output.events.push(UiEvent::ShowCharacter { name: character, storage });
        }
        Command::Tag { name, attrs } if name == "chara_hide" || name == "chara_hide_all" => {
            let character = attrs.get("name").cloned().unwrap_or_else(|| "all".to_string());
            output.events.push(UiEvent::HideCharacter { name: character });
        }
        Command::Tag { name, attrs } if name == "button" => {
            output.events.push(UiEvent::Button {
                label: attrs.get("hint").cloned().unwrap_or_default(),
                storage: attrs.get("storage").cloned(),
                target: attrs.get("target").cloned(),
            });
            state.waiting_for_input = true;
        }
        Command::Tag { name, attrs } if name == "eval" => {
            if let Some(expression) = attrs.get("exp") {
                apply_eval(expression, state);
            }
        }
        Command::Tag { name, attrs } if name == "jump" => {
            if let Some(target) = attrs.get("target") {
                let label = target.trim_start_matches('*');
                if let Some(index) = scenario.labels.get(label) {
                    state.pc = *index;
                    output.jumped_to = Some(label.to_string());
                }
            }
        }
        Command::Tag { name, .. } if name == "p" || name == "p_" => {
            state.waiting_for_input = true;
        }
        _ => {}
    }

    output
}

fn apply_eval(expression: &str, state: &mut GameState) {
    let expression = expression.trim().replace(' ', "");
    let Some((left, right)) = expression.split_once('=') else { return };
    let variable = left.trim().trim_start_matches("f.");
    if variable.is_empty() { return; }
    if (right.starts_with('"') && right.ends_with('"')) || (right.starts_with('\'') && right.ends_with('\'')) {
        state.string_variables.insert(variable.to_string(), right[1..right.len() - 1].to_string());
        return;
    }

    let normalized = right.replace("(f.", "f.").replace("||0)", "");
    if let Ok(value) = normalized.parse::<i64>() {
        state.set_variable(variable, value);
        return;
    }

    for operator in ['+', '-', '*', '/'] {
        if let Some((left_operand, right_operand)) = normalized.split_once(operator) {
            let left_value = operand_value(left_operand, state);
            let right_value = operand_value(right_operand, state);
            let value = match operator {
                '+' => left_value + right_value,
                '-' => left_value - right_value,
                '*' => left_value * right_value,
                '/' if right_value != 0 => left_value / right_value,
                _ => return,
            };
            state.set_variable(variable, value);
            return;
        }
    }
}

fn evaluate_condition(expression: &str, state: &GameState) -> bool {
    let expression = expression.trim();
    if let Some(parts) = split_condition(expression, "||") {
        return parts.into_iter().any(|part| evaluate_condition(part, state));
    }
    if let Some(parts) = split_condition(expression, "&&") {
        return parts.into_iter().all(|part| evaluate_condition(part, state));
    }
    let expression = expression.trim_matches(|character| character == '(' || character == ')').trim();
    for operator in ["==", "!=", ">=", "<=", ">", "<"] {
        if let Some((left, right)) = expression.split_once(operator) {
            let left = left.trim();
            let right = right.trim().trim_matches('\'').trim_matches('"');
            if let Some(name) = left.strip_prefix("f.") {
                if let Some(value) = state.string_variables.get(name) {
                    return match operator {
                        "==" => value == right,
                        "!=" => value != right,
                        _ => false,
                    };
                }
            }
            let left_value = operand_value(left, state);
            let right_value = right.parse::<i64>().unwrap_or_else(|_| operand_value(right, state));
            return match operator {
                "==" => left_value == right_value,
                "!=" => left_value != right_value,
                ">=" => left_value >= right_value,
                "<=" => left_value <= right_value,
                ">" => left_value > right_value,
                "<" => left_value < right_value,
                _ => false,
            };
        }
    }
    operand_value(expression, state) != 0
}

fn split_condition<'a>(expression: &'a str, separator: &str) -> Option<Vec<&'a str>> {
    let parts: Vec<&str> = expression.split(separator).collect();
    (parts.len() > 1).then_some(parts)
}

fn operand_value(operand: &str, state: &GameState) -> i64 {
    operand.strip_prefix("f.")
        .and_then(|name| name.parse::<i64>().ok().or_else(|| Some(state.variable(name))))
        .or_else(|| operand.parse::<i64>().ok())
        .unwrap_or_default()
}

fn render_text(text: &str, state: &GameState) -> String {
    let mut rendered = text.to_string();
    let mut search_from = 0;
    while let Some(relative_start) = rendered[search_from..].find("[emb exp=\"") {
        let start = search_from + relative_start;
        let value_start = start + 10;
        let Some(relative_end) = rendered[value_start..].find("\"]") else { break };
        let end = value_start + relative_end;
        let expression = &rendered[value_start..end];
        let value = expression.strip_prefix("f.").map(|name| state.variable(name)).unwrap_or_default();
        rendered.replace_range(start..end + 2, &value.to_string());
        search_from = start + value.to_string().len();
    }
    rendered
}

#[no_mangle]
pub extern "C" fn tf_runtime_version() -> *const c_char {
    static VERSION: &[u8] = b"Teaching Feeling Rust runtime 0.1\0";
    VERSION.as_ptr().cast()
}

pub fn parse_scenario(source: &str) -> Result<Scenario, ParseError> {
    let mut scenario = Scenario::default();

    for line in source.lines() {
        let trimmed = line.trim();
        if trimmed.is_empty() {
            continue;
        }
        if let Some(label) = trimmed.strip_prefix('*') {
            let index = scenario.commands.len();
            scenario.labels.insert(label.trim().to_string(), index);
            scenario.commands.push(Command::Label(label.trim().to_string()));
            continue;
        }
        if trimmed.starts_with(';') {
            scenario.commands.push(Command::Comment);
            continue;
        }
        if trimmed.starts_with('[') {
            scenario.commands.extend(parse_inline_commands(trimmed)?);
        } else {
            scenario.commands.push(Command::Text(trimmed.to_string()));
        }
    }

    Ok(scenario)
}

fn parse_inline_commands(line: &str) -> Result<Vec<Command>, ParseError> {
    let mut commands = Vec::new();
    let mut cursor = 0;

    while let Some(relative_start) = line[cursor..].find('[') {
        let start = cursor + relative_start;
        if start > cursor {
            let text = line[cursor..start].trim();
            if !text.is_empty() { commands.push(Command::Text(text.to_string())); }
        }
        let Some(relative_end) = line[start..].find(']') else {
            commands.push(Command::Text(line[start..].to_string()));
            break;
        };
        let end = start + relative_end + 1;
        commands.push(parse_tag(&line[start..end])?);
        cursor = end;
    }

    if cursor < line.len() {
        let text = line[cursor..].trim();
        if !text.is_empty() { commands.push(Command::Text(text.to_string())); }
    }
    Ok(commands)
}

fn parse_tag(line: &str) -> Result<Command, ParseError> {
    let end = line.find(']').unwrap_or(line.len());
    let inside = line.get(1..end).unwrap_or_default().trim();
    let mut name_end = inside.len();
    for (index, character) in inside.char_indices() {
        if character.is_whitespace() { name_end = index; break; }
    }
    let name = &inside[..name_end];
    if name.is_empty() { return Err(ParseError::MissingTagName(line.to_string())); }
    let mut attrs = HashMap::new();

    let mut cursor = name_end;
    while cursor < inside.len() {
        while inside[cursor..].chars().next().is_some_and(char::is_whitespace) { cursor += 1; }
        if cursor >= inside.len() { break; }
        let key_start = cursor;
        while cursor < inside.len() && inside.as_bytes()[cursor] != b'=' { cursor += 1; }
        if cursor >= inside.len() { break; }
        let key = inside[key_start..cursor].trim();
        cursor += 1;
        while cursor < inside.len() && inside[cursor..].chars().next().is_some_and(char::is_whitespace) { cursor += 1; }
        if cursor >= inside.len() { attrs.insert(key.to_string(), String::new()); break; }
        let quote = inside.as_bytes()[cursor] == b'"';
        if quote { cursor += 1; }
        let value_start = cursor;
        if quote {
            while cursor < inside.len() && inside.as_bytes()[cursor] != b'"' { cursor += 1; }
        } else {
            while cursor < inside.len() && !inside.as_bytes()[cursor].is_ascii_whitespace() { cursor += 1; }
        }
        attrs.insert(key.to_string(), inside[value_start..cursor].to_string());
        if quote && cursor < inside.len() { cursor += 1; }
    }

    Ok(Command::Tag { name: name.to_string(), attrs })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn indexes_labels_and_tags() {
        let scenario = parse_scenario("*start\nHello\n[jump target=\"*next\"]\n*next").unwrap();
        assert_eq!(scenario.labels.get("start"), Some(&0));
        assert_eq!(scenario.labels.get("next"), Some(&3));
        assert!(matches!(scenario.commands[2], Command::Tag { .. }));
    }

    #[test]
    fn executes_basic_money_eval_and_jump() {
        let scenario = parse_scenario("*start\n[eval exp=\"f.zince=1000\"]\n[eval exp=\"f.zince=f.zince+250\"]\n[jump target=\"*done\"]\n*done\nHello").unwrap();
        let mut state = GameState::default();
        for _ in 0..5 { execute_step(&scenario, &mut state); }
        assert_eq!(state.variable("zince"), 1250);
        assert_eq!(state.pc, 5);
    }

    #[test]
    fn executes_if_else_branch() {
        let scenario = parse_scenario("[eval exp=\"f.step=2\"]\n[if exp=\"f.step>=3\"]\nWrong\n[else]\nRight\n[endif]").unwrap();
        let mut state = GameState::default();
        let mut text = Vec::new();
        for _ in 0..6 { text.extend(execute_step(&scenario, &mut state).text); }
        assert_eq!(text, vec!["Right"]);
    }

    #[test]
    fn saves_and_loads_game_state() {
        let mut state = GameState::default();
        state.set_variable("zince", 5000);
        let saved = state.save_json().unwrap();
        let loaded = GameState::load_json(&saved).unwrap();
        assert_eq!(loaded.variable("zince"), 5000);
    }

    #[test]
    fn renders_embedded_variables() {
        let mut state = GameState::default();
        state.set_variable("zince", 1234);
        assert_eq!(render_text("Tài khoản [emb exp=\"f.zince\"]", &state), "Tài khoản 1234");
    }

    #[test]
    fn emits_ui_events() {
        let scenario = parse_scenario("[cm][image layer=\"base\" storage=\"bg/home.jpg\"][button hint=\"Start\" target=\"*start\"]").unwrap();
        let mut state = GameState::default();
        let output = execute_step(&scenario, &mut state);
        assert_eq!(output.events, vec![UiEvent::ClearMessage]);
        let output = execute_step(&scenario, &mut state);
        assert_eq!(output.events, vec![UiEvent::ShowImage { layer: "base".into(), storage: "bg/home.jpg".into() }]);
        let output = execute_step(&scenario, &mut state);
        assert_eq!(output.events[0], UiEvent::Button { label: "Start".into(), storage: None, target: Some("*start".into()) });
    }

    #[test]
    fn runs_until_text_input() {
        let scenario = parse_scenario("[cm][eval exp=\"f.zince=1000\"]Hello").unwrap();
        let mut state = GameState::default();
        let output = state.run_until_input(&scenario, 20);
        assert_eq!(state.variable("zince"), 1000);
        assert_eq!(output.text, vec!["Hello"]);
    }
}
