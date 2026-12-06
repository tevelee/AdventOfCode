import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day12

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day12 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("""
            initial state: #..#.#..##......###...###

            ...## => #
            ..#.. => #
            .#... => #
            .#.#. => #
            .#.## => #
            .##.. => #
            .#### => #
            #.#.# => #
            #.### => #
            ##.#. => #
            ##.## => #
            ###.. => #
            ###.# => #
            ####. => #
            """)
            #expect(problem.solvePart1(generations: 20) == 325)
        }

        @Test
        func part2_plantMovesRightEachGeneration() throws {
            let problem = try CurrentPuzzle("""
            initial state: #

            .#... => #
            """)
            #expect(problem.solvePart2() == 50_000_000_000)
        }

        @Test
        func potNumbers() throws {
            let problem = try CurrentPuzzle("initial state: #..##....\n\n..#.. => .")
            #expect(problem.solvePart1(generations: 0) == 7)
        }

        @Test
        func isolatedPlantDies() throws {
            let problem = try CurrentPuzzle("initial state: ..#..\n\n..#.. => .")
            #expect(problem.solvePart1(generations: 1) == 0)
        }

        @Test
        func emptyCenterRemainsEmpty() throws {
            let problem = try CurrentPuzzle("initial state: ##.##\n\n##.## => .")
            #expect(problem.solvePart1(generations: 1) == 0)
        }

        @Test
        func plantWithTwoNeighborsSurvives() throws {
            let problem = try CurrentPuzzle("initial state: .##.#\n\n.##.# => #")
            #expect(problem.solvePart1(generations: 1) == 2)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(generations: 20) == 3061)
            #expect(problem.solvePart2() == 4_049_999_998_575)
        }
    }
}
