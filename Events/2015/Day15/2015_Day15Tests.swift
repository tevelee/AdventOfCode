import AoC_2015
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2015_Day15

extension Year2015 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day15 {
        private let example: Input = """
        Butterscotch: capacity -1, durability -2, flavor 6, texture 3, calories 8
        Cinnamon: capacity 2, durability 3, flavor -2, texture -1, calories 3
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 62_842_880)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 57_600_000)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 18_965_440)
            #expect(problem.solvePart2() == 15_862_900)
        }
    }
}
