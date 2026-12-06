import AoC_2023
import Testing

private typealias CurrentPuzzle = AoC_2023_Day6

extension Year2023 {
    struct Day6 {
        private let example: Input = """
        Time:      7  15   30
        Distance:  9  40  200
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 288)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 71503)
        }

        @Test
        func tyingTheRecordDoesNotWin() throws {
            let problem = try CurrentPuzzle("Time: 7\nDistance: 12")
            #expect(problem.solvePart1() == 0)
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func largeWinningDistances() throws {
            let problem = try CurrentPuzzle("Time: 10000000000\nDistance: 0")
            #expect(problem.solvePart2() == 9_999_999_999)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 138_915)
            #expect(problem.solvePart2() == 27_340_847)
        }
    }
}
