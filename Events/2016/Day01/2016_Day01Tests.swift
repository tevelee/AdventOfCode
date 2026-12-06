import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day1

extension Year2016 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day1 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle("R2, L3")
            #expect(problem.solvePart1() == 5)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle("R2, R2, R2")
            #expect(problem.solvePart1() == 2)
        }

        @Test
        func part1_intro3() throws {
            let problem = try CurrentPuzzle("R5, L5, R5, R3")
            #expect(problem.solvePart1() == 12)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("R8, R4, R4, R8")
            #expect(problem.solvePart2() == 4)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 287)
            #expect(problem.solvePart2() == 133)
        }
    }
}
