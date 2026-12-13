import Foundation

struct StatusModel: Codable {
    let host: String?
    let uptime: String?
    let health_score: Int?
    let health_score_msg: String?
    let hardware: Hardware?
    let cpu: CPU?
    let memory: Memory?

    struct Hardware: Codable {
        let model: String?
        let cpu_model: String?
        let total_ram: String?
        let disk_size: String?
        let os_version: String?
    }
    struct CPU: Codable {
        let usage: Double?
        let core_count: Int?
        let load1: Double?
    }
    struct Memory: Codable {
        let used: Int64?
        let total: Int64?
        let used_percent: Double?
        let swap_used: Int64?
        let pressure: String?
    }
}