# Teaching Feeling iOS shell

This is the native iOS shell for the Rust port. It lets the user choose the game folder through the iOS Files picker and keeps the selected security-scoped URL for the current session.

The project is generated from `project.yml` with XcodeGen on a macOS CI runner. The game renderer and full TyranoScript runtime are still being ported, so the current `Mở game` action is a placeholder.
