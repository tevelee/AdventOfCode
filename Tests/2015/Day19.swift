import AoC_2015
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2015_Day19
extension CurrentPuzzle: Puzzle {}

private struct Day19 {
    private let example: Input = """
    e => H
    e => O
    H => HO
    H => OH
    O => HH

    HOH
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 4)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 3)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 509)
        #expect(problem.solvePart2() == 195)
    }
}
