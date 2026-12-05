@testable import AoC_2017
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2017_Day6

@Suite(.disabled("Puzzle solution pending"))
private struct Day6 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("0 2 7 0")
        #expect(problem.solvePart1() == 5)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle("0 2 7 0")
        #expect(problem.solvePart2() == 4)
    }

    @Test
    func reallocationCycles() throws {
        let problem = try CurrentPuzzle("0 2 7 0")
        #expect((1...5).map { problem.banks(after: $0) } == [
            [2, 4, 1, 2], [3, 1, 2, 3], [0, 2, 3, 4], [1, 3, 4, 1], [2, 4, 1, 2]
        ])
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 6681)
        #expect(problem.solvePart2() == 2392)
    }
}
