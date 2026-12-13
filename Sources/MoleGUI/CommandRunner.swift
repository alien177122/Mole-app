import Foundation
import Combine

final class CommandRunner: ObservableObject, @unchecked Sendable {
    @Published var output: String = ""
    @Published var isRunning: Bool = false
    @Published var exitCode: Int32? = nil

    private var process: Process?
    private var stdoutPipe: Pipe?
    private var stderrPipe: Pipe?

    func run(_ arguments: [String], dryRun: Bool = false) {
        guard !isRunning else { return }
        output = ""
        exitCode = nil
        isRunning = true

        let proc = Process()
        proc.executableURL = URL(fileURLWithPath: "/opt/homebrew/bin/mo")
        var args = arguments
        if dryRun && !args.contains("--dry-run") {
            args.append("--dry-run")
        }
        proc.arguments = args

        let outPipe = Pipe()
        let errPipe = Pipe()
        proc.standardOutput = outPipe
        proc.standardError = errPipe
        self.stdoutPipe = outPipe
        self.stderrPipe = errPipe

        outPipe.fileHandleForReading.readabilityHandler = { [weak self] handle in
            let data = handle.availableData
            if data.isEmpty { return }
            if let str = String(data: data, encoding: .utf8) {
                DispatchQueue.main.async {
                    self?.output += str
                }
            }
        }
        errPipe.fileHandleForReading.readabilityHandler = { [weak self] handle in
            let data = handle.availableData
            if data.isEmpty { return }
            if let str = String(data: data, encoding: .utf8) {
                DispatchQueue.main.async {
                    self?.output += str
                }
            }
        }

        proc.terminationHandler = { [weak self] p in
            DispatchQueue.main.async {
                self?.isRunning = false
                self?.exitCode = p.terminationStatus
                self?.stdoutPipe?.fileHandleForReading.readabilityHandler = nil
                self?.stderrPipe?.fileHandleForReading.readabilityHandler = nil
                MoleNotifications.notify(title: "Mole", body: "Command finished (exit \(p.terminationStatus))")
            }
        }

        do {
            try proc.run()
            self.process = proc
        } catch {
            DispatchQueue.main.async {
                self.output = "Failed to start: \(error.localizedDescription)"
                self.isRunning = false
            }
        }
    }

    func cancel() {
        process?.terminate()
    }
}