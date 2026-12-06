import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day14

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day14 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle("9")
            #expect(problem.solvePart1() == "5158916779")
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle("5")
            #expect(problem.solvePart1() == "0124515891")
        }

        @Test
        func part2_intro1() throws {
            let problem = try CurrentPuzzle("51589")
            #expect(problem.solvePart2() == 9)
        }

        @Test
        func part2_intro2() throws {
            let problem = try CurrentPuzzle("01245")
            #expect(problem.solvePart2() == 5)
        }

        @Test
        func eighteenRecipes() throws {
            let problem = try CurrentPuzzle("18")
            #expect(problem.solvePart1() == "9251071085")
        }

        @Test
        func twoThousandEighteenRecipes() throws {
            let problem = try CurrentPuzzle("2018")
            #expect(problem.solvePart1() == "5941429882")
        }

        @Test
        func sequenceAfterEighteen() throws {
            let problem = try CurrentPuzzle("92510")
            #expect(problem.solvePart2() == 18)
        }

        @Test
        func sequenceAfterTwoThousandEighteen() throws {
            let problem = try CurrentPuzzle("59414")
            #expect(problem.solvePart2() == 2018)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == "1342316410")
            #expect(problem.solvePart2() == 20_235_230)
        }
    }
}
