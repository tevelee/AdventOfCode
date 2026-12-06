import Foundation
import FetchEvents
import Testing

private struct PuzzleCheckoutTests {
    private let emptyManifest = "// Puzzle file fingerprint: " + String(repeating: "0", count: 64)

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
        #expect(firstPartManifest != emptyManifest)
        #expect(bothPartsManifest != firstPartManifest)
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
        #expect(try String(contentsOf: manifest, encoding: .utf8) != emptyManifest)
    }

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
