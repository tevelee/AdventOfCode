import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day10

extension Year2015 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day10 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("1")
            #expect(problem.solvePart1(iterations: 5) == 6)
        }

        @Test
        func oneTwoTwoOnes() throws {
            let problem = try CurrentPuzzle("211")
            #expect(problem.lookAndSay() == "1221")
        }

        @Test
        func oneOne() throws {
            let problem = try CurrentPuzzle("1")
            #expect(problem.lookAndSay() == "11")
        }

        @Test
        func twoOnes() throws {
            let problem = try CurrentPuzzle("11")
            #expect(problem.lookAndSay() == "21")
        }

        @Test
        func oneTwoOneOne() throws {
            let problem = try CurrentPuzzle("21")
            #expect(problem.lookAndSay() == "1211")
        }

        @Test
        func threeRuns() throws {
            let problem = try CurrentPuzzle("1211")
            #expect(problem.lookAndSay() == "111221")
        }

        @Test
        func sixDigits() throws {
            let problem = try CurrentPuzzle("111221")
            #expect(problem.lookAndSay() == "312211")
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("1")
            #expect(problem.solvePart2() == 1_166_642)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(iterations: 40) == 492_982)
            #expect(problem.solvePart2() == 6_989_950)
        }
    }
}
