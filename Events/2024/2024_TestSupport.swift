import AoC_2024
import PuzzleTestSupport
import Utils

extension Puzzle {
    init(fileID: String = #fileID) throws {
        try self.init(.live(in: .module, fileID: fileID))
    }
}

extension AoC_2024_Day18 {
    convenience init(range: ClosedRange<Int>, fileID: String = #fileID) throws {
        try self.init(.live(in: .module, fileID: fileID), range: range)
    }
}
