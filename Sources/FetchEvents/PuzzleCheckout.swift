import Foundation

struct PuzzleCheckout {
    let root: URL
    private var manifest: URL { root.appending(component: "Package.swift") }

    func needsInput(for day: PuzzleDay) throws -> Bool {
        let url = day.dayDirectory(in: root).appending(component: day.inputFileName)
        if !FileManager.default.fileExists(atPath: url.path) { return true }
        return try url.resourceValues(forKeys: [.fileSizeKey]).fileSize == 0
    }

    func register(_ day: PuzzleDay, solution: String, tests: String, input: Data?,
                  statements: (part1: String, part2: String?)) throws {
        let files = FileManager.default
        try files.createDirectory(at: root, withIntermediateDirectories: true)
        // Serialize the read/modify/write of Package.swift across concurrent fetches.
        let directory = open(root.path, O_RDONLY)
        guard directory >= 0 else { throw POSIXError(.init(rawValue: errno) ?? .EIO) }
        defer { close(directory) }
        guard flock(directory, LOCK_EX) == 0 else { throw POSIXError(.init(rawValue: errno) ?? .EIO) }

        let updatedManifest = try manifestRegistering(day)
        let folder = day.dayDirectory(in: root)
        try files.createDirectory(at: folder, withIntermediateDirectories: true)
        func createIfMissing(_ name: String, text: String) throws {
            let url = folder.appending(component: name)
            if !files.fileExists(atPath: url.path) {
                try text.write(to: url, atomically: true, encoding: .utf8)
            }
        }
        try createIfMissing("\(day.fileStem).swift", text: solution)
        try createIfMissing("\(day.fileStem)Tests.swift", text: tests)
        if let input, try needsInput(for: day) {
            try input.write(to: folder.appending(component: day.inputFileName), options: .atomic)
        } else {
            try createIfMissing(day.inputFileName, text: "")
        }
        try statements.part1.write(to: folder.appending(component: day.statementFileName(part: 1)), atomically: true, encoding: .utf8)
        try statements.part2?.write(to: folder.appending(component: day.statementFileName(part: 2)), atomically: true, encoding: .utf8)
        // Publish the new target membership after all of its files exist.
        try updatedManifest?.write(to: manifest, atomically: true, encoding: .utf8)
    }

    private func manifestRegistering(_ day: PuzzleDay) throws -> String? {
        guard FileManager.default.fileExists(atPath: manifest.path) else { return nil } // Standalone archive.
        var text = try String(contentsOf: manifest, encoding: .utf8)
        let lines = text.split(omittingEmptySubsequences: false, whereSeparator: \.isNewline)
        guard let begin = lines.firstIndex(where: { $0.trimmingCharacters(in: .whitespaces) == "// Begin puzzle days" }),
              let end = lines.lastIndex(where: { $0.trimmingCharacters(in: .whitespaces) == "// End puzzle days" }),
              begin < end else { throw RegistrationError.invalidInventory }

        var inventory: [Int: Int] = [:]
        for line in lines[(begin + 1)..<end] {
            guard let match = line.wholeMatch(of: /\h*(\d{4})\h*:\h*(\d+)\h*,\h*/),
                  let year = Int(match.1), let last = Int(match.2), PuzzleDay.days(in: year).contains(last),
                  inventory[year] == nil else { throw RegistrationError.invalidInventory }
            inventory[year] = last
        }
        let previous = inventory[day.year, default: 0]
        if day.day <= previous { return nil }
        guard day.day == previous + 1 else { throw RegistrationError.missingDay(year: day.year, day: previous + 1) }
        inventory[day.year] = day.day
        let newline = text.contains("\r\n") ? "\r\n" : "\n"
        let entries = inventory.sorted { $0.key < $1.key }.map { "    \($0.key): \($0.value)," }
        text.replaceSubrange(lines[begin].endIndex..<lines[end].startIndex,
                             with: newline + entries.joined(separator: newline) + newline)
        return text
    }

    enum RegistrationError: Error, Equatable, CustomStringConvertible {
        case invalidInventory
        case missingDay(year: Int, day: Int)

        var description: String {
            switch self {
            case .invalidInventory: "Expected a puzzle-day inventory in Package.swift between the Begin and End puzzle days comments."
            case let .missingDay(year, day): "Register \(year) day \(day) before adding a later day."
            }
        }
    }
}
