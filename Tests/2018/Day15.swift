import AoC_2018
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2018_Day15
extension CurrentPuzzle: Puzzle {}

private struct Day15 {
    private let example: Input = """
    #######
    #.G...#
    #...EG#
    #.#.#G#
    #..G#E#
    #.....#
    #######
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 27_730)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 4988)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 269_430)
        #expect(problem.solvePart2() == 55_160)
    }
}
