import AoC_2017
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2017_Day21

extension Year2017 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day21 {
        private let example: Input = """
        ../.# => ##./#../...
        .#./..#/### => #..#/..../..../#..#
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1(iterations: 2) == 12)
        }

        @Test
        func part2_intro1() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2(iterations: 1) == 4)
        }

        @Test
        func part2_intro2() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2(iterations: 2) == 12)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(iterations: 5) == 120)
            #expect(problem.solvePart2(iterations: 18) == 2_204_099)
        }
    }
}
