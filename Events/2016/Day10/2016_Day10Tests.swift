import AoC_2016
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2016_Day10

extension Year2016 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day10 {
        private let example: Input = """
        value 5 goes to bot 2
        bot 2 gives low to bot 1 and high to bot 0
        value 3 goes to bot 1
        bot 1 gives low to output 1 and high to bot 0
        bot 0 gives low to output 2 and high to output 0
        value 2 goes to bot 2
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1(comparing: 2, and: 5) == 2)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 30)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(comparing: 17, and: 61) == 73)
            #expect(problem.solvePart2() == 3965)
        }
    }
}
