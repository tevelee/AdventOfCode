import PuzzleTestSupport
import Utils

protocol Puzzle {
    init(_ input: Input) throws
}

extension Puzzle {
    init(fileID: String = #fileID) throws {
        try self.init(.live(in: .module, fileID: fileID))
    }
}
