import AoC_2022
import Testing

private typealias CurrentPuzzle = AoC_2022_Day5

extension Year2022 {
    struct Day5 {
        private let example: Input = """
            [D]
        [N] [C]
        [Z] [M] [P]
         1   2   3

        move 1 from 2 to 1
        move 3 from 1 to 3
        move 2 from 2 to 1
        move 1 from 1 to 2
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == "CMZ")
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == "MCD")
        }

        @Test
        func movingCratesOntoTheirOwnStackPreservesTheirOrder() throws {
            let problem = try CurrentPuzzle("""
            [A]
            [B]
             1

            move 2 from 1 to 1
            """)
            #expect(problem.solvePart1() == "A")
            #expect(problem.solvePart2() == "A")
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == "WHTLRMZRC")
            #expect(problem.solvePart2() == "GMPMLWNMG")
        }
    }
}
