import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day23

extension Year2020 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day23 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle("389125467")
            #expect(problem.solvePart1(moves: 10) == "92658374")
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle("389125467")
            #expect(problem.solvePart1(moves: 100) == "67384529")
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("389125467")
            #expect(problem.solvePart2() == 149_245_887_792)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(moves: 100) == "68245739")
            #expect(problem.solvePart2() == 219_634_632_000)
        }
    }
}
