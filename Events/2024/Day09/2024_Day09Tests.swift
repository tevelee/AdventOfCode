import AoC_2024
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2024_Day9

extension Year2024 {
    struct Day9 {
        private let example: Input = "2333133121414131402"

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 1_928)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 2_858)
        }

        @Test(.bug("https://www.reddit.com/r/adventofcode/comments/1hahd9s/comment/m18n5vw/"))
        func part2_reddit() throws {
            let problem = try CurrentPuzzle("23331331214141314022113")
            #expect(problem.solvePart2() == 3_317)
        }

        @Test
        func emptyFileJoinsTwoGaps() throws {
            let problem = try CurrentPuzzle("12023")
            #expect(problem.solvePart1() == 12)
            #expect(problem.solvePart2() == 12)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 6_154_342_787_400)
            #expect(problem.solvePart2() == 6_183_632_723_350)
        }
    }
}
