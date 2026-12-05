import AoC_2016
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2016_Day11

@Suite(.disabled("Puzzle solution pending"))
private struct Day11 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("""
        The first floor contains a hydrogen-compatible microchip and a lithium-compatible microchip.
        The second floor contains a hydrogen generator.
        The third floor contains a lithium generator.
        The fourth floor contains nothing relevant.
        """)
        #expect(problem.solvePart1() == 11)
    }

    @Test
    func part2_extraPairs() throws {
        let problem = try CurrentPuzzle("""
        The first floor contains nothing relevant.
        The second floor contains nothing relevant.
        The third floor contains nothing relevant.
        The fourth floor contains nothing relevant.
        """)
        #expect(problem.solvePart2() == 15)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 37)
        #expect(problem.solvePart2() == 61)
    }
}
