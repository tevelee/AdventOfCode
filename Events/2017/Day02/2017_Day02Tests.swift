import AoC_2017
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2017_Day2

@Suite(.disabled("Puzzle solution pending"))
private struct Day2 {
    @Test
    func part1_intro() async throws {
        let problem = CurrentPuzzle("""
        5 1 9 5
        7 5 3
        2 4 6 8
        """)
        #expect(try await problem.solvePart1() == 18)
    }

    @Test
    func part2_intro() async throws {
        let problem = CurrentPuzzle("""
        5 9 2 8
        9 4 7 3
        3 8 6 5
        """)
        #expect(try await problem.solvePart2() == 9)
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(try await problem.solvePart1() == 42_378)
        #expect(try await problem.solvePart2() == 246)
    }
}
