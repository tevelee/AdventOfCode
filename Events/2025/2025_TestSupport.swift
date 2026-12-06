import PuzzleTestSupport
import Utils

protocol Puzzle {
    init(_ input: Input) async throws
}

extension Puzzle {
    init(fileID: String = #fileID) async throws {
        try await self.init(.live(in: .module, fileID: fileID))
    }
}
