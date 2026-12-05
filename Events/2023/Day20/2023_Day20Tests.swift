import AoC_2023
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2023_Day20

private struct Day20 {
    @Test
    func part1_intro1() throws {
        let problem = try CurrentPuzzle(#"""
        broadcaster -> a, b, c
        %a -> b
        %b -> c
        %c -> inv
        &inv -> a
        """#)
        #expect(problem.solvePart1() == 32_000_000)
    }

    @Test
    func part1_intro2() throws {
        let problem = try CurrentPuzzle(#"""
        broadcaster -> a
        %a -> inv, con
        &inv -> b
        %b -> con
        &con -> output
        """#)
        #expect(problem.solvePart1() == 11_687_500)
    }

    @Test
    func part1_eachRunCountsItsOwnPulses() throws {
        let problem = try CurrentPuzzle("broadcaster -> a\n%a -> out")
        #expect(problem.solvePart1() == 1_250_000)
        #expect(problem.solvePart1() == 1_250_000)
    }

    @Test
    func part1_onlyLowPulses() throws {
        let problem = try CurrentPuzzle("broadcaster -> out")
        #expect(problem.solvePart1() == 0)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 814_934_624)
        #expect(problem.solvePart2() == 228_282_646_835_717)
    }
}
