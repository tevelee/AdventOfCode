import AoC_2024
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2024_Day13

extension Year2024 {
    struct Day13 {
        private let example: Input = """
        Button A: X+94, Y+34
        Button B: X+22, Y+67
        Prize: X=8400, Y=5400

        Button A: X+26, Y+66
        Button B: X+67, Y+21
        Prize: X=12748, Y=12176

        Button A: X+17, Y+86
        Button B: X+84, Y+37
        Prize: X=7870, Y=6450

        Button A: X+69, Y+23
        Button B: X+27, Y+71
        Prize: X=18641, Y=10279
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 480)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 875_318_608_908)
        }

        @Test
        func parallelButtonsUseTheCheapestFeasibleCombination() throws {
            let problem = try CurrentPuzzle("""
            Button A: X+8, Y+8
            Button B: X+2, Y+2
            Prize: X=22, Y=22
            """)
            #expect(problem.solvePart1() == 9)
            #expect(problem.solvePart2() == 3_750_000_000_009)
        }

        @Test
        func boundedPressesCannotReachEveryIntegerSolution() throws {
            let problem = try CurrentPuzzle("""
            Button A: X+1, Y+0
            Button B: X+0, Y+1
            Prize: X=101, Y=1

            Button A: X+1, Y+1
            Button B: X+2, Y+1
            Prize: X=1, Y=2
            """)
            #expect(problem.solvePart1() == 0)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 32_026)
            #expect(problem.solvePart2() == 89_013_607_072_065)
        }
    }
}
