import AoC_2021
import Testing

private typealias CurrentPuzzle = AoC_2021_Day17
extension CurrentPuzzle: Puzzle {}

private struct Day17 {
    private let example: Input = "target area: x=20..30, y=-10..-5"

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 45)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 112)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 35_511)
        #expect(problem.solvePart2() == 3282)
    }
}
