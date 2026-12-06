import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day8

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day8 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("2 3 0 3 10 11 12 1 1 0 1 99 2 1 1 2")
            #expect(problem.solvePart1() == 138)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("2 3 0 3 10 11 12 1 1 0 1 99 2 1 1 2")
            #expect(problem.solvePart2() == 66)
        }

        @Test
        func metadataOfFirstLeaf() throws {
            let problem = try CurrentPuzzle("0 3 10 11 12")
            #expect(problem.solvePart2() == 33)
        }

        @Test
        func metadataOfNestedLeaf() throws {
            let problem = try CurrentPuzzle("0 1 99")
            #expect(problem.solvePart2() == 99)
        }

        @Test
        func missingSecondChild() throws {
            let problem = try CurrentPuzzle("1 1 0 1 99 2")
            #expect(problem.solvePart2() == 0)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 40_701)
            #expect(problem.solvePart2() == 21_399)
        }
    }
}
