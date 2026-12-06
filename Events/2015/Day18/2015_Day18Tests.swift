import AoC_2015
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2015_Day18

extension Year2015 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day18 {
        private let example: Input = """
        .#.#.#
        ...##.
        #....#
        ..#...
        #.#..#
        ####..
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1(steps: 4) == 4)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2(steps: 5) == 17)
        }

        @Test
        func normalLightsWalkthrough() throws {
            let problem = try CurrentPuzzle(example)
            #expect((0...4).map { problem.solvePart1(steps: $0) } == [15, 11, 8, 4, 4])
        }

        @Test
        func stuckCornersWalkthrough() throws {
            let problem = try CurrentPuzzle(example)
            #expect((0...5).map { problem.solvePart2(steps: $0) } == [17, 18, 18, 18, 14, 17])
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(steps: 100) == 1061)
            #expect(problem.solvePart2(steps: 100) == 1006)
        }
    }
}
