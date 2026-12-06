import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day17

extension Year2020 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day17 {
        private let example: Input = """
        .#.
        ..#
        ###
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1(cycles: 6) == 112)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2(cycles: 6) == 848)
        }

        @Test
        func threeDimensionalSlices() throws {
            let problem = try CurrentPuzzle(example)
            #expect((0...3).map { problem.solvePart1(cycles: $0) } == [5, 11, 21, 38])
        }

        @Test
        func fourDimensionalSlices() throws {
            let problem = try CurrentPuzzle(example)
            #expect((0...2).map { problem.solvePart2(cycles: $0) } == [5, 29, 60])
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(cycles: 6) == 218)
            #expect(problem.solvePart2(cycles: 6) == 1908)
        }
    }
}
