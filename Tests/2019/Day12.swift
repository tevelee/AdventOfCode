import AoC_2019
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2019_Day12
extension CurrentPuzzle: Puzzle {}

private struct Day12 {
    private let example: Input = """
    <x=-1, y=0, z=2>
    <x=2, y=-10, z=-7>
    <x=4, y=-8, z=8>
    <x=3, y=5, z=-1>
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1(steps: 10) == 179)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 2772)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 10_189)
        #expect(problem.solvePart2() == 469_671_086_427_712)
    }
}
