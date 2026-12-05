@testable import AoC_2020
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2020_Day25

@Suite(.disabled("Puzzle solution pending"))
private struct Day25 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("""
        5764801
        17807724
        """)
        #expect(problem.solvePart1() == 14_897_079)
    }

    @Test
    func cardAndDoorLoopSizes() throws {
        let problem = try CurrentPuzzle("5764801\n17807724")
        #expect(problem.loopSizes() == [8, 11])
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 3_286_137)
    }
}
