import AoC_2021
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2021_Day7

private struct Day7 {
    private let example: Input = "16,1,2,0,4,2,7,1,2,14"

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 37)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 168)
    }

    @Test
    func crabsAlreadyAlignedAwayFromOrigin() {
        let problem = CurrentPuzzle("100,100")
        #expect(problem.solvePart1() == 0)
        #expect(problem.solvePart2() == 0)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 336_131)
        #expect(problem.solvePart2() == 92_676_646)
    }
}
