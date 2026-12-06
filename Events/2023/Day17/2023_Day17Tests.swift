import AoC_2023
import Testing

private typealias CurrentPuzzle = AoC_2023_Day17

extension Year2023 {
    struct Day17 {
        private let firstExample: Input = #"""
        2413432311323
        3215453535623
        3255245654254
        3446585845452
        4546657867536
        1438598798454
        4457876987766
        3637877979653
        4654967986887
        4564679986453
        1224686865563
        2546548887735
        4322674655533
        """#

        private let secondExample: Input = #"""
        111111111111
        999999999991
        999999999991
        999999999991
        999999999991
        """#

        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle(firstExample)
            #expect(problem.solvePart1() == 102)
        }

        @Test
        func part2_intro1() throws {
            let problem = try CurrentPuzzle(firstExample)
            #expect(problem.solvePart2() == 94)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle(secondExample)
            #expect(problem.solvePart1() == 59)
        }

        @Test
        func part2_intro2() throws {
            let problem = try CurrentPuzzle(secondExample)
            #expect(problem.solvePart2() == 71)
        }

        @Test
        func theStartingBlockCostsNothing() throws {
            let problem = try CurrentPuzzle("9")
            #expect(problem.solvePart1() == 0)
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func theUltraCrucibleCanFinishOnItsFirstRun() throws {
            let problem = try CurrentPuzzle("12345")
            #expect(problem.solvePart2() == 14)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 785)
            #expect(problem.solvePart2() == 922)
        }
    }
}
