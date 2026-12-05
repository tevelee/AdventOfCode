import Foundation
@testable import FetchEvents
import Testing

private struct PuzzleCheckoutTests {
    private let inventory = """
    // Begin puzzle days
        2026: 4,
    // End puzzle days
    """

    @Test
    func registeringTwicePreservesHandwrittenFilesAndRefreshesTheStatements() throws {
        let root = URL.temporaryDirectory.appending(component: UUID().uuidString)
        let checkout = PuzzleCheckout(root: root)
        let day = PuzzleDay(year: 2026, day: 5)
        let folder = day.dayDirectory(in: root)
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: root) }
        let manifest = root.appending(component: "Package.swift")
        try inventory.write(to: manifest, atomically: true, encoding: .utf8)

        let input = folder.appending(component: day.inputFileName)
        try Data("saved".utf8).write(to: input)
        try checkout.register(day, solution: "solution", tests: "tests", input: nil, statements: ("part one", nil))
        try checkout.register(day, solution: "replacement", tests: "replacement", input: Data("replacement".utf8),
                              statements: ("updated", "part two"))

        #expect(try String(contentsOf: manifest, encoding: .utf8) == inventory.replacingOccurrences(of: "2026: 4", with: "2026: 5"))
        #expect(try String(contentsOf: folder.appending(component: "2026_Day05.swift"), encoding: .utf8) == "solution")
        #expect(try String(contentsOf: folder.appending(component: "2026_Day05Tests.swift"), encoding: .utf8) == "tests")
        #expect(try String(contentsOf: input, encoding: .utf8) == "saved")
        #expect(try String(contentsOf: folder.appending(component: day.statementFileName(part: 1)), encoding: .utf8) == "updated")
        #expect(try String(contentsOf: folder.appending(component: day.statementFileName(part: 2)), encoding: .utf8) == "part two")
    }

    @Test
    func firstDayOfANewYearJoinsTheManifestInventory() throws {
        let root = URL.temporaryDirectory.appending(component: UUID().uuidString)
        try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: root) }
        let manifest = root.appending(component: "Package.swift")
        try inventory.write(to: manifest, atomically: true, encoding: .utf8)

        let day = PuzzleDay(year: 2027, day: 1)
        try PuzzleCheckout(root: root).register(day, solution: "", tests: "", input: nil, statements: ("one", nil))
        #expect(try String(contentsOf: manifest, encoding: .utf8).contains("2026: 4,\n    2027: 1,"))
    }

    @Test
    func missingOrUnrecognizedRegistrationFailsBeforeCreatingTheDay() throws {
        let root = URL.temporaryDirectory.appending(component: UUID().uuidString)
        try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: root) }
        let checkout = PuzzleCheckout(root: root)
        let day = PuzzleDay(year: 2026, day: 6)
        for manifest in [inventory, "let package = Package()"] {
            try manifest.write(to: root.appending(component: "Package.swift"), atomically: true, encoding: .utf8)
            #expect(throws: PuzzleCheckout.RegistrationError.self) {
                try checkout.register(day, solution: "", tests: "", input: nil, statements: ("part one", nil))
            }
            #expect(!FileManager.default.fileExists(atPath: day.dayDirectory(in: root).path))
        }
    }
}
