import AoC_2018
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2018_Day1

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day1 {
        private let example: Input = """
        +1
        -2
        +3
        +1
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 3)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 2)
        }

        @Test
        func threeIncreases() throws {
            let problem = try CurrentPuzzle("+1\n+1\n+1")
            #expect(problem.solvePart1() == 3)
        }

        @Test
        func backToZero() throws {
            let problem = try CurrentPuzzle("+1\n+1\n-2")
            #expect(problem.solvePart1() == 0)
        }

        @Test
        func threeDecreases() throws {
            let problem = try CurrentPuzzle("-1\n-2\n-3")
            #expect(problem.solvePart1() == -6)
        }

        @Test
        func repeatsStartingFrequency() throws {
            let problem = try CurrentPuzzle("+1\n-1")
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func repeatsTen() throws {
            let problem = try CurrentPuzzle("+3\n+3\n+4\n-2\n-4")
            #expect(problem.solvePart2() == 10)
        }

        @Test
        func repeatsFive() throws {
            let problem = try CurrentPuzzle("-6\n+3\n+8\n+5\n-6")
            #expect(problem.solvePart2() == 5)
        }

        @Test
        func repeatsFourteen() throws {
            let problem = try CurrentPuzzle("+7\n+7\n-2\n-7\n-4")
            #expect(problem.solvePart2() == 14)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 547)
            #expect(problem.solvePart2() == 76414)
        }
    }
}
