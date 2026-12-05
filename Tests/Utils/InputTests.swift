import Foundation
import Testing
import Utils

private struct PuzzleInput {
    @Test
    func recordsAndParagraphsAgreeAcrossSources() async throws {
        let literal: Input = "one\r\n\r\ntwo\n\nthree\n"
        let text = try literal.wholeInput
        let url = FileManager.default.temporaryDirectory.appending(component: UUID().uuidString)
        try text.write(to: url, atomically: true, encoding: .utf8)
        defer { try? FileManager.default.removeItem(at: url) }

        for input in [literal, .text(text), .contentsOfFile(url)] {
            let lines = input.lines
            #expect(try await Array(lines) == ["one", "two", "three"])
            #expect(try await Array(lines) == ["one", "two", "three"])
            #expect(try input.wholeInput.paragraphs == [["one"], ["two"], ["three"]])
        }
    }

    @Test
    func missingFileThrowsOnIteration() async {
        let url = FileManager.default.temporaryDirectory.appending(component: UUID().uuidString)
        let lines = Input.contentsOfFile(url).lines
        await #expect(throws: (any Error).self) { try await Array(lines) }
    }
}
