import CryptoKit
import Foundation

package struct PuzzleCheckout {
    private let root: URL

    package init(root: URL) {
        self.root = root
    }

    func needsInput(for day: PuzzleDay) throws -> Bool {
        let url = day.dayDirectory(in: root).appending(component: day.inputFileName)
        if !FileManager.default.fileExists(atPath: url.path) { return true }
        return try url.resourceValues(forKeys: [.fileSizeKey]).fileSize == 0
    }

    package func register(_ day: PuzzleDay, solution: String, tests: String, input: Data?,
                          statements: (part1: String, part2: String?)) throws {
        let files = FileManager.default
        try files.createDirectory(at: root, withIntermediateDirectories: true)
        // Serialize the read/modify/write of Package.swift across concurrent fetches.
        let directory = open(root.path, O_RDONLY)
        guard directory >= 0 else { throw POSIXError(.init(rawValue: errno) ?? .EIO) }
        defer { close(directory) }
        guard flock(directory, LOCK_EX) == 0 else { throw POSIXError(.init(rawValue: errno) ?? .EIO) }

        let manifest = try PackageManifest(at: root.appending(component: "Package.swift"))
        let folder = day.dayDirectory(in: root)
        try files.createDirectory(at: folder, withIntermediateDirectories: true)
        func createIfMissing(_ name: String, in directory: URL, text: String) throws {
            let url = directory.appending(component: name)
            if !files.fileExists(atPath: url.path) {
                try text.write(to: url, atomically: true, encoding: .utf8)
            }
        }
        try createIfMissing("\(day.year)_TestSupport.swift", in: day.eventDirectory(in: root), text: Self.eventTestSupport)
        try createIfMissing("\(day.fileStem).swift", in: folder, text: solution)
        try createIfMissing("\(day.fileStem)Tests.swift", in: folder, text: tests)
        if let input, try needsInput(for: day) {
            try input.write(to: folder.appending(component: day.inputFileName), options: .atomic)
        } else {
            try createIfMissing(day.inputFileName, in: folder, text: "")
        }
        try statements.part1.write(to: folder.appending(component: day.statementFileName(part: 1)), atomically: true, encoding: .utf8)
        try statements.part2?.write(to: folder.appending(component: day.statementFileName(part: 2)), atomically: true, encoding: .utf8)
        try manifest?.refresh(for: root.appending(component: "Events"))
    }

    private static let eventTestSupport = """
        import PuzzleTestSupport
        import Utils

        extension Puzzle {
            init(fileID: String = #fileID) throws {
                try self.init(.live(in: .module, fileID: fileID))
            }
        }

        """
}

private struct PackageManifest {
    let url: URL
    let contents: String
    let fingerprint: Substring

    init?(at url: URL) throws {
        guard FileManager.default.fileExists(atPath: url.path) else { return nil } // Standalone archive.
        self.url = url
        contents = try String(contentsOf: url, encoding: .utf8)
        guard let match = contents.firstMatch(of: #/^// Puzzle file fingerprint: ([0-9a-f]{64})$/#.anchorsMatchLineEndings()) else {
            throw CocoaError(.fileReadCorruptFile, userInfo: [
                NSFilePathErrorKey: url.path,
                NSLocalizedDescriptionKey: "Missing puzzle file fingerprint in \(url.path).",
            ])
        }
        fingerprint = match.1
    }

    func refresh(for eventsDirectory: URL) throws {
        let paths = try FileManager.default.subpathsOfDirectory(atPath: eventsDirectory.path)
            .filter { $0.hasSuffix(".swift") || $0.hasSuffix(".md") || $0.hasSuffix(".txt") }
            .sorted()
        let digest = SHA256.hash(data: Data(paths.joined(separator: "\n").utf8))
            .map { String(format: "%02x", $0) }.joined()
        guard fingerprint != digest else { return }
        let updated = contents.replacingCharacters(in: fingerprint.startIndex..<fingerprint.endIndex, with: digest)
        try updated.write(to: url, atomically: true, encoding: .utf8)
    }
}
