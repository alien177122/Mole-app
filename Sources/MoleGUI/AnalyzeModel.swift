import Foundation

struct AnalyzeEntry: Codable, Identifiable {
    let scan_status: String?
    let name: String
    let path: String
    let size: Int64
    let is_dir: Bool
    var id: String { path }
}

struct AnalyzeResult: Codable {
    let scan_status: String?
    let path: String?
    let overview: Bool?
    let entries: [AnalyzeEntry]?
}