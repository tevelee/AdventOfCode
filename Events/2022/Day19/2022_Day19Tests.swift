import AoC_2022
import Testing

private typealias CurrentPuzzle = AoC_2022_Day19

extension Year2022 {
    struct Day19 {
        private let example: Input = """
        Blueprint 1: Each ore robot costs 4 ore. Each clay robot costs 2 ore. Each obsidian robot costs 3 ore and 14 clay. Each geode robot costs 2 ore and 7 obsidian.
        Blueprint 2: Each ore robot costs 2 ore. Each clay robot costs 3 ore. Each obsidian robot costs 3 ore and 8 clay. Each geode robot costs 3 ore and 12 obsidian.
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 33)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 56 * 62)
        }

        @Test
        func oreRobotsCanStillBeUsefulAfterObsidianProductionStarts() throws {
            let problem = try CurrentPuzzle("""
            Blueprint 1: Each ore robot costs 2 ore. Each clay robot costs 1 ore. Each obsidian robot costs 3 ore and 1 clay. Each geode robot costs 8 ore and 4 obsidian.
            """)
            #expect(problem.solvePart1() == 65)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 1150)
            #expect(problem.solvePart2() == 37_367)
        }
    }
}
