import AoC_2021
import Testing

private typealias CurrentPuzzle = AoC_2021_Day9

extension Year2021 {
    struct Day9 {
        private let example: Input = """
        2199943210
        3987894921
        9856789892
        8767896789
        9899965678
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 15)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 1134)
        }

        @Test
        func adjacentEqualHeightsDrainTowardSeparateLowPoints() {
            let problem = CurrentPuzzle("011090")
            #expect(problem.solvePart2() == 4)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 508)
            #expect(problem.solvePart2() == 1_564_640)
        }
    }
}
