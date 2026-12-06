import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day17

extension Year2016 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day17 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("ihgpwlah")
            #expect(problem.solvePart1() == "DDRRRD")
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("ihgpwlah")
            #expect(problem.solvePart2() == 370)
        }

        @Test
        func closedVault() throws {
            let problem = try CurrentPuzzle("hijkl")
            #expect(problem.solvePart1() == "")
        }

        @Test
        func secondShortestPath() throws {
            let problem = try CurrentPuzzle("kglvqrro")
            #expect(problem.solvePart1() == "DDUDRLRRUDRD")
        }

        @Test
        func thirdShortestPath() throws {
            let problem = try CurrentPuzzle("ulqzkmiv")
            #expect(problem.solvePart1() == "DRURDRUDDLLDLUURRDULRLDUUDDDRR")
        }

        @Test
        func secondLongestPath() throws {
            let problem = try CurrentPuzzle("kglvqrro")
            #expect(problem.solvePart2() == 492)
        }

        @Test
        func thirdLongestPath() throws {
            let problem = try CurrentPuzzle("ulqzkmiv")
            #expect(problem.solvePart2() == 830)
        }

        @Test
        func doorsDependOnPath() throws {
            let problem = try CurrentPuzzle("hijkl")
            #expect(problem.availableMoves(after: "") == ["D"])
            #expect(problem.availableMoves(after: "D") == ["U", "R"])
            #expect(problem.availableMoves(after: "DR").isEmpty)
            #expect(problem.availableMoves(after: "DU") == ["R"])
            #expect(problem.availableMoves(after: "DUR").isEmpty)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == "DRDRULRDRD")
            #expect(problem.solvePart2() == 384)
        }
    }
}
