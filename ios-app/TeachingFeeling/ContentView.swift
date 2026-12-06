import SwiftUI
import UniformTypeIdentifiers

struct ContentView: View {
    @State private var showingPicker = false
    @State private var selectedFolder: URL?
    @State private var status = "Chưa chọn dữ liệu game"
    private let runtimeVersion = String(cString: tf_runtime_version())

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Image(systemName: "gamecontroller.fill")
                    .font(.system(size: 52)).foregroundStyle(.blue)
                Text("Teaching Feeling").font(.largeTitle.bold())
                Text(status).multilineTextAlignment(.center).foregroundStyle(.secondary)
                Text(runtimeVersion).font(.caption).foregroundStyle(.tertiary)
                Button("Chọn thư mục game") { showingPicker = true }
                    .buttonStyle(.borderedProminent)
                if selectedFolder != nil {
                    Button("Mở game") {
                        status = "Runtime Rust đã nhận dữ liệu. Phần hiển thị game sẽ được kết nối tiếp theo."
                    }.buttonStyle(.bordered)
                }
                Spacer()
            }
            .padding().navigationTitle("Launcher")
            .fileImporter(isPresented: $showingPicker, allowedContentTypes: [.folder], allowsMultipleSelection: false) { result in
                switch result {
                case .success(let urls):
                    guard let url = urls.first, url.startAccessingSecurityScopedResource() else {
                        status = "Không được cấp quyền đọc thư mục"; return
                    }
                    selectedFolder = url
                    status = "Đã chọn: \(url.lastPathComponent)"
                case .failure(let error):
                    status = "Không thể chọn thư mục: \(error.localizedDescription)"
                }
            }
        }
    }
}
