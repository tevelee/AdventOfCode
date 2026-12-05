import AoC_2021
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2021_Day6

private struct Day6 {
    private let example: Input = "3,4,3,1,2"

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 5934)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 26_984_457_539)
    }

    @Test
    func fishWithTimerZeroSpawnsOnFirstDay() {
        let problem = CurrentPuzzle("0")
        #expect(problem.solvePart1() == 1_421)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 352_195)
        #expect(problem.solvePart2() == 1_600_306_001_288)
    }
}
