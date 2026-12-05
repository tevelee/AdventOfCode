import AoC_2022
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2022_Day14

private struct Day14 {
    private let example: Input = """
    498,4 -> 498,6 -> 496,6
    503,4 -> 502,4 -> 502,9 -> 494,9
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 24)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 93)
    }

    @Test
    func sandStopsWhenRockShelfBlocksTheSource() throws {
        let scan: Input = "499,1 -> 501,1"
        let problem = try CurrentPuzzle(scan)
        #expect(problem.solvePart1() == 1)
        #expect(problem.solvePart2() == 1)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 683)
        #expect(problem.solvePart2() == 28_821)
    }
}
