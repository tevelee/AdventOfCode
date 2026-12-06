import AoC_2024
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2024_Day7

extension Year2024 {
    struct Day7 {
        private let example: Input = """
        190: 10 19
        3267: 81 40 27
        83: 17 5
        156: 15 6
        7290: 6 8 6 15
        161011: 16 10 13
        192: 17 8 14
        21037: 9 7 18 13
        292: 11 6 16 20
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 3_749)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 11_387)
        }

        @Test
        func zeroCanResetAnOversizedIntermediateResult() throws {
            let problem = try CurrentPuzzle("5: 100 0 5")
            #expect(problem.solvePart1() == 5)
        }

        @Test
        func concatenationKeepsTrailingZeroes() throws {
            let problem = try CurrentPuzzle("120: 12 0")
            #expect(problem.solvePart2() == 120)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 5_512_534_574_980)
            #expect(problem.solvePart2() == 328_790_210_468_594)
        }
    }
}
