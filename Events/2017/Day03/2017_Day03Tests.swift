import AoC_2017
import Testing

private typealias CurrentPuzzle = AoC_2017_Day3

extension Year2017 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day3 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle("12")
            #expect(problem.solvePart1() == 3)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle("1024")
            #expect(problem.solvePart1() == 31)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("747")
            #expect(problem.solvePart2() == 806)
        }

        @Test
        func accessPort() throws {
            let problem = try CurrentPuzzle("1")
            #expect(problem.solvePart1() == 0)
        }

        @Test
        func directlyBelowPort() throws {
            let problem = try CurrentPuzzle("23")
            #expect(problem.solvePart1() == 2)
        }

        @Test
        func firstLargerNeighborSum() throws {
            let problem = try CurrentPuzzle("1")
            #expect(problem.solvePart2() == 2)
        }

        @Test
        func spiralNeighborSums() throws {
            let problem = try CurrentPuzzle("747")
            #expect(problem.neighborSums(count: 23) == [
                1, 1, 2, 4, 5, 10, 11, 23, 25, 26, 54, 57, 59, 122, 133, 142, 147, 304, 330, 351, 362, 747, 806,
            ])
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 552)
            #expect(problem.solvePart2() == 330_785)
        }
    }
}
