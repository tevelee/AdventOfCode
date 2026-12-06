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
        try updatingManifest {
            let files = FileManager.default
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
        }
    }

    package func refreshManifest() throws {
        try updatingManifest {}
    }

    private func updatingManifest(after writeFiles: () throws -> Void) throws {
        let files = FileManager.default
        try files.createDirectory(at: root, withIntermediateDirectories: true)
        // Serialize the read/modify/write of Package.swift across concurrent fetches.
        let directory = open(root.path, O_RDONLY)
        guard directory >= 0 else { throw POSIXError(.init(rawValue: errno) ?? .EIO) }
        defer { close(directory) }
        guard flock(directory, LOCK_EX) == 0 else { throw POSIXError(.init(rawValue: errno) ?? .EIO) }

        let manifest = try PackageManifest(at: root.appending(component: "Package.swift"))
        try writeFiles()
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
    let inventory: Range<String.Index>

    init?(at url: URL) throws {
        guard FileManager.default.fileExists(atPath: url.path) else { return nil } // Standalone archive.
        self.url = url
        contents = try String(contentsOf: url, encoding: .utf8)
        guard let begin = contents.range(of: "    // Begin puzzle inventory\n"),
              let end = contents.range(of: "    // End puzzle inventory", range: begin.upperBound..<contents.endIndex) else {
            throw CocoaError(.fileReadCorruptFile, userInfo: [
                NSFilePathErrorKey: url.path,
                NSLocalizedDescriptionKey: "Missing puzzle inventory in \(url.path).",
            ])
        }
        inventory = begin.upperBound..<end.lowerBound
    }

    func refresh(for eventsDirectory: URL) throws {
        let directories = try FileManager.default.contentsOfDirectory(at: eventsDirectory, includingPropertiesForKeys: [.isDirectoryKey])
        let years = try directories.filter { directory in
            try directory.lastPathComponent.wholeMatch(of: /[0-9]{4}/) != nil
                && directory.resourceValues(forKeys: [.isDirectoryKey]).isDirectory == true
        }.sorted { $0.lastPathComponent > $1.lastPathComponent }
        let entries = try years.map(Self.entry(for:)).joined()
        guard contents[inventory] != entries else { return }
        let updated = contents.replacingCharacters(in: inventory, with: entries)
        try updated.write(to: url, atomically: true, encoding: .utf8)
    }

    private static func entry(for directory: URL) throws -> String {
        let year = directory.lastPathComponent
        let paths = Set(try FileManager.default.subpathsOfDirectory(atPath: directory.path))
        let days = paths.compactMap { $0.wholeMatch(of: /Day([0-9]{2})/)?.1 }.sorted()
        func daysWithFile(_ suffix: String) -> [Int] {
            days.compactMap { day in
                paths.contains("Day\(day)/\(year)_Day\(day)\(suffix)") ? Int(day) : nil
            }
        }
        func list(_ days: [Int]) -> String {
            if let first = days.first, let last = days.last, days.count > 2, days.count == last - first + 1 {
                return "Array(\(first)...\(last))"
            }
            return days.description
        }

        let solutions = daysWithFile(".swift")
        var arguments = ["solutions: \(list(solutions))"]
        for (label, suffix) in [("tests", "Tests.swift"), ("inputs", ".txt"), ("part1", "_Part1.md"), ("part2", "_Part2.md")] {
            let days = daysWithFile(suffix)
            if days != solutions { arguments.append("\(label): \(list(days))") }
        }
        if paths.contains("\(year)_Imports.swift") { arguments.append("hasImports: true") }
        if !paths.contains("\(year)_TestSupport.swift") { arguments.append("hasTestSupport: false") }
        return "    event(\(year), \(arguments.joined(separator: ", "))),\n"
    }
}
