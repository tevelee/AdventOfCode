import AoC_2020
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2020_Day13

private struct Day13 {
    private let example: Input = """
    939
    7,13,x,x,59,x,31,19
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 295)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 1_068_781)
    }

    @Test
    func seventeenThirteenNineteen() throws {
        let problem = try CurrentPuzzle("0\n17,x,13,19")
        #expect(problem.solvePart2() == 3417)
    }

    @Test
    func consecutiveBuses() throws {
        let problem = try CurrentPuzzle("0\n67,7,59,61")
        #expect(problem.solvePart2() == 754_018)
    }

    @Test
    func gapAfterFirstBus() throws {
        let problem = try CurrentPuzzle("0\n67,x,7,59,61")
        #expect(problem.solvePart2() == 779_210)
    }

    @Test
    func gapAfterSecondBus() throws {
        let problem = try CurrentPuzzle("0\n67,7,x,59,61")
        #expect(problem.solvePart2() == 1_261_476)
    }

    @Test
    func longBusCycles() throws {
        let problem = try CurrentPuzzle("0\n1789,37,47,1889")
        #expect(problem.solvePart2() == 1_202_161_486)
    }

    @Test
    func alignmentFitsEvenWhenTheCombinedPeriodIsTooLarge() throws {
        let problem = try CurrentPuzzle("0\n1000000007,1000000008,1000000009")
        #expect(problem.solvePart2() == 1_000_000_007)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 2045)
        #expect(problem.solvePart2() == 402_251_700_208_309)
    }
}
