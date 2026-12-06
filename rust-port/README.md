# Teaching Feeling Rust port

Đây là nền runtime Rust đầu tiên cho bản port native. Nó lập chỉ mục nhãn, câu thoại và tag TyranoScript từ các file `.ks`.

Port native hoàn chỉnh còn cần runtime biểu diễn, bộ máy biến `f.*`, điều kiện `if/elsif`, `eval`, `jump/call`, nút bấm, audio, save và lớp giao diện iOS. File `TeachingFeeling.exe` không được dùng trong runtime Rust.

Chạy bộ phân tích thử:

```text
cargo run --manifest-path rust-port/Cargo.toml -- data/scenario/first.ks
```
