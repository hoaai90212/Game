use std::{env, fs, path::PathBuf};
use teaching_feeling_rust_port::parse_scenario;

fn main() {
    let path = env::args().nth(1).map(PathBuf::from).unwrap_or_else(|| {
        PathBuf::from("../data/scenario/first.ks")
    });

    let source = fs::read_to_string(&path).unwrap_or_else(|error| {
        eprintln!("Không đọc được {}: {error}", path.display());
        std::process::exit(1);
    });

    match parse_scenario(&source) {
        Ok(scenario) => println!(
            "Đã đọc {} lệnh và {} nhãn từ {}",
            scenario.commands.len(),
            scenario.labels.len(),
            path.display()
        ),
        Err(error) => {
            eprintln!("Lỗi phân tích kịch bản: {error}");
            std::process::exit(1);
        }
    }
}
