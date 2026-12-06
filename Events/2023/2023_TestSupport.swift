import PuzzleTestSupport
import Utils

extension Puzzle {
    init(fileID: String = #fileID) throws {
        try self.init(.live(in: .module, fileID: fileID))
    }
}
