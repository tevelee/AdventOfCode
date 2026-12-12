import FetchEvents
import Foundation
import Testing

private struct PuzzleCheckoutTests {
    private let emptyManifest = "    // Begin puzzle inventory\n    // End puzzle inventory\n"

    @Test
    func refetchingPreservesHandwrittenFilesAndRefreshesTheStatements() throws {
        let root = URL.temporaryDirectory.appending(component: UUID().uuidString)
        let checkout = PuzzleCheckout(root: root)
        let day = PuzzleDay(year: 2026, day: 5)
        let folder = day.dayDirectory(in: root)
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: root) }
        let manifest = root.appending(component: "Package.swift")
        try emptyManifest.write(to: manifest, atomically: true, encoding: .utf8)

        let input = folder.appending(component: day.inputFileName)
        try Data("saved".utf8).write(to: input)
        try checkout.register(day, solution: "solution", tests: "tests", input: nil, statements: ("part one", nil))
        let support = day.eventDirectory(in: root).appending(component: "2026_TestSupport.swift")
        try "custom event support".write(to: support, atomically: true, encoding: .utf8)
        let firstPartManifest = try String(contentsOf: manifest, encoding: .utf8)
        try checkout.register(day, solution: "replacement", tests: "replacement", input: Data("replacement".utf8),
                              statements: ("updated", "part two"))

        let bothPartsManifest = try String(contentsOf: manifest, encoding: .utf8)
        #expect(firstPartManifest.contains("event(2026, solutions: [5], part2: [])"))
        #expect(bothPartsManifest.contains("event(2026, solutions: [5])"))
        try checkout.register(day, solution: "", tests: "", input: nil, statements: ("updated again", "part two"))
        #expect(try String(contentsOf: manifest, encoding: .utf8) == bothPartsManifest)
        #expect(try String(contentsOf: folder.appending(component: "2026_Day05.swift"), encoding: .utf8) == "solution")
        #expect(try String(contentsOf: folder.appending(component: "2026_Day05Tests.swift"), encoding: .utf8) == "tests")
        #expect(try String(contentsOf: support, encoding: .utf8) == "custom event support")
        #expect(try String(contentsOf: input, encoding: .utf8) == "saved")
        #expect(try String(contentsOf: folder.appending(component: day.statementFileName(part: 1)), encoding: .utf8) == "updated again")
        #expect(try String(contentsOf: folder.appending(component: day.statementFileName(part: 2)), encoding: .utf8) == "part two")
    }

    @Test
    func fetchingALaterDayOfANewYearLeavesEarlierDaysAbsent() throws {
        let root = URL.temporaryDirectory.appending(component: UUID().uuidString)
        try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: root) }
        let manifest = root.appending(component: "Package.swift")
        try emptyManifest.write(to: manifest, atomically: true, encoding: .utf8)

        let day = PuzzleDay(year: 2027, day: 3)
        try PuzzleCheckout(root: root).register(day, solution: "", tests: "", input: nil, statements: ("one", nil))
        let contents = try FileManager.default.contentsOfDirectory(atPath: day.eventDirectory(in: root).path)
        #expect(contents.sorted() == ["2027_TestSupport.swift", "Day03"])
        #expect(try String(contentsOf: manifest, encoding: .utf8).contains("event(2027, solutions: [3], part2: [])"))
    }

    @MainActor @Test
    func refreshingRegistersHandwrittenAndInputOnlyDays() async throws {
        let root = URL.temporaryDirectory.appending(component: UUID().uuidString)
        let year = root.appending(path: "Events/2027")
        defer { try? FileManager.default.removeItem(at: root) }
        for path in ["Day02/2027_Day02.swift", "Day02/2027_Day02_Part1.md", "Day04/2027_Day04Tests.swift",
                     "Day09/2027_Day09.txt", "2027_Imports.swift"] {
            let url = year.appending(path: path)
            try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
            try Data().write(to: url)
        }
        let manifest = root.appending(component: "Package.swift")
        try emptyManifest.write(to: manifest, atomically: true, encoding: .utf8)
        var command = try FetchEvents.parse([root.path, "--refresh-manifest"])
        try await command.run()
        let contents = try String(contentsOf: manifest, encoding: .utf8)
        #expect(contents.contains("event(2027, solutions: [2], tests: [4], inputs: [9], part2: [], hasImports: true, hasTestSupport: false)"))

        try FileManager.default.removeItem(at: year.appending(path: "Day09/2027_Day09.txt"))
        try await command.run()
        #expect(try String(contentsOf: manifest, encoding: .utf8).contains("inputs: []"))
    }

    #if os(macOS)
        @Test
        func manifestDescribesTheLibraryWithoutACheckout() throws {
            // SwiftPM can evaluate a Git dependency's manifest before checking out its sources.
            let root = URL.temporaryDirectory.appending(component: UUID().uuidString)
            try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
            defer { try? FileManager.default.removeItem(at: root) }
            let tests = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
            let package = tests.deletingLastPathComponent().deletingLastPathComponent()
            try FileManager.default.copyItem(at: package.appending(component: "Package.swift"), to: root.appending(component: "Package.swift"))

            let swift = Process()
            swift.executableURL = URL(fileURLWithPath: "/usr/bin/env")
            swift.arguments = ["swift", "package", "--package-path", root.path, "dump-package"]
            let output = Pipe()
            swift.standardOutput = output
            try swift.run()
            let data = output.fileHandleForReading.readDataToEndOfFile()
            swift.waitUntilExit()
            try #require(swift.terminationStatus == 0)
            let manifest = try #require(JSONSerialization.jsonObject(with: data) as? [String: Any])
            let targets = try #require(manifest["targets"] as? [[String: Any]])
            let library = try #require(targets.first { $0["name"] as? String == "AoC-2023" })
            #expect((library["sources"] as? [String])?.contains("Day21/2023_Day21.swift") == true)
        }
    #endif

    @Test
    func unrecognizedManifestFailsBeforeCreatingTheDay() throws {
        let root = URL.temporaryDirectory.appending(component: UUID().uuidString)
        try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: root) }
        let checkout = PuzzleCheckout(root: root)
        let day = PuzzleDay(year: 2026, day: 6)
        try "let package = Package()".write(to: root.appending(component: "Package.swift"), atomically: true, encoding: .utf8)
        #expect(throws: CocoaError.self) {
            try checkout.register(day, solution: "", tests: "", input: nil, statements: ("part one", nil))
        }
        #expect(!FileManager.default.fileExists(atPath: day.dayDirectory(in: root).path))
    }
}
