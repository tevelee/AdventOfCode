import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day9

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day9 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle("9 players; last marble is worth 25 points")
            #expect(problem.solvePart1() == 32)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle("10 players; last marble is worth 1618 points")
            #expect(problem.solvePart1() == 8317)
        }

        @Test
        func thirteenPlayers() throws {
            let problem = try CurrentPuzzle("13 players; last marble is worth 7999 points")
            #expect(problem.solvePart1() == 146_373)
        }

        @Test
        func seventeenPlayers() throws {
            let problem = try CurrentPuzzle("17 players; last marble is worth 1104 points")
            #expect(problem.solvePart1() == 2764)
        }

        @Test
        func twentyOnePlayers() throws {
            let problem = try CurrentPuzzle("21 players; last marble is worth 6111 points")
            #expect(problem.solvePart1() == 54_718)
        }

        @Test
        func thirtyPlayers() throws {
            let problem = try CurrentPuzzle("30 players; last marble is worth 5807 points")
            #expect(problem.solvePart1() == 37_305)
        }

        @Test
        func hundredTimesAsManyMarbles() throws {
            let problem = try CurrentPuzzle("9 players; last marble is worth 25 points")
            #expect(problem.solvePart2() == 6693)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 382_055)
            #expect(problem.solvePart2() == 3_133_277_384)
        }
    }
}
