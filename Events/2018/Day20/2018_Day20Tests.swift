import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day20

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day20 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle("^WNE$")
            #expect(problem.solvePart1() == 3)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle("^ENWWW(NEEE|SSE(EE|N))$")
            #expect(problem.solvePart1() == 10)
        }

        @Test
        func part2_roomsBeyondThreshold() throws {
            let problem = try CurrentPuzzle("^WNE$")
            #expect(problem.solvePart2(minimumDoors: 2) == 2)
        }

        @Test
        func rejoinsAfterBranch() throws {
            let problem = try CurrentPuzzle("^N(E|W)N$")
            #expect(problem.solvePart1() == 3)
        }

        @Test
        func optionalLoops() throws {
            let problem = try CurrentPuzzle("^ENNWSWW(NEWS|)SSSEEN(WNSE|)EE(SWEN|)NNN$")
            #expect(problem.solvePart1() == 18)
        }

        @Test
        func twentyThreeDoors() throws {
            let problem = try CurrentPuzzle("^ESSWWN(E|NNENN(EESS(WNSE|)SSS|WWWSSSSE(SW|NNNE)))$")
            #expect(problem.solvePart1() == 23)
        }

        @Test
        func thirtyOneDoors() throws {
            let problem = try CurrentPuzzle("^WSSEESWWWNW(S|NENNEEEENN(ESSSSW(NWSW|SSEN)|WSWWN(E|WWS(E|SS))))$")
            #expect(problem.solvePart1() == 31)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 3872)
            #expect(problem.solvePart2(minimumDoors: 1000) == 8600)
        }
    }
}
