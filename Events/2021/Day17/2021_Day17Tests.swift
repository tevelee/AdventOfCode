import AoC_2021
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2021_Day17

private struct Day17 {
    private let example: Input = "target area: x=20..30, y=-10..-5"

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 45)
    }

    @Test
    func targetReachedAfterHorizontalMotionStops() throws {
        let target: Input = "target area: x=-1..-1, y=-2..-2"
        let problem = try CurrentPuzzle(target)
        #expect(problem.solvePart1() == 1)
        #expect(problem.solvePart2() == 2)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 112)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 35_511)
        #expect(problem.solvePart2() == 3282)
    }
}
