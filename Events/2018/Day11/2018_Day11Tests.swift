import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day11

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day11 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle("18")
            #expect(problem.solvePart1() == "33,45")
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle("42")
            #expect(problem.solvePart1() == "21,61")
        }

        @Test
        func part2_intro1() throws {
            let problem = try CurrentPuzzle("18")
            #expect(problem.solvePart2() == "90,269,16")
        }

        @Test
        func part2_intro2() throws {
            let problem = try CurrentPuzzle("42")
            #expect(problem.solvePart2() == "232,251,12")
        }

        @Test
        func serialEight() throws {
            let problem = try CurrentPuzzle("8")
            #expect(problem.powerLevel(x: 3, y: 5) == 4)
        }

        @Test
        func serialFiftySeven() throws {
            let problem = try CurrentPuzzle("57")
            #expect(problem.powerLevel(x: 122, y: 79) == -5)
        }

        @Test
        func serialThirtyNine() throws {
            let problem = try CurrentPuzzle("39")
            #expect(problem.powerLevel(x: 217, y: 196) == 0)
        }

        @Test
        func serialSeventyOne() throws {
            let problem = try CurrentPuzzle("71")
            #expect(problem.powerLevel(x: 101, y: 153) == 4)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == "235,38")
            #expect(problem.solvePart2() == "233,146,13")
        }
    }
}
