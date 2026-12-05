import AoC_2018
import PuzzleTestSupport
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2018_Day17

private struct Day17 {
    private let example: Input = """
    x=495, y=2..7
    y=7, x=495..501
    x=501, y=3..7
    x=498, y=2..4
    x=506, y=1..2
    x=498, y=10..13
    x=504, y=10..13
    y=13, x=498..504
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 57)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 29)
    }

    @Test
    func waterDropsPastADeepVein() throws {
        let problem = try CurrentPuzzle("x=501, y=100000..100000")
        #expect(problem.solvePart1() == 1)
        #expect(problem.solvePart2() == 0)
    }

    @Test
    func settlingBelowASpillSupportsTheRowAbove() throws {
        let problem = try CurrentPuzzle("""
        x=498, y=1..5
        x=502, y=1..5
        y=5, x=498..502
        x=500, y=3..3
        """)
        #expect(problem.solvePart1() == 21)
        #expect(problem.solvePart2() == 11)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 37_858)
        #expect(problem.solvePart2() == 30_410)
    }
}
