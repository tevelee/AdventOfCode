import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day12
extension CurrentPuzzle: Puzzle {}

private struct Day12 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("""
        initial state: #..#.#..##......###...###

        ...## => #
        ..#.. => #
        .#... => #
        .#.#. => #
        .#.## => #
        .##.. => #
        .#### => #
        #.#.# => #
        #.### => #
        ##.#. => #
        ##.## => #
        ###.. => #
        ###.# => #
        ####. => #
        """)
        #expect(problem.solvePart1() == 325)
    }

    @Test
    func part2_plantMovesRightEachGeneration() throws {
        let problem = try CurrentPuzzle("""
        initial state: #

        .#... => #
        """)
        #expect(problem.solvePart2() == 50_000_000_000)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 3061)
        #expect(problem.solvePart2() == 4_049_999_998_575)
    }
}
