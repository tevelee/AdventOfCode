import AoC_2025
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2025_Day7

extension Year2025 {
    struct Day7 {
        private let example: Input = """
        .......S.......
        ...............
        .......^.......
        ...............
        ......^.^......
        ...............
        .....^.^.^.....
        ...............
        ....^.^...^....
        ...............
        ...^.^...^.^...
        ...............
        ..^...^.....^..
        ...............
        .^.^.^.^.^...^.
        ...............
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 21)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 40)
        }

        @Test
        func part2_adjacentSplittersActOnTheSameIncomingRow() throws {
            let problem = try CurrentPuzzle("""
            ..S..
            ..^..
            ...^.
            .^^..
            """)
            #expect(problem.solvePart2() == 5)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 1_507)
            #expect(problem.solvePart2() == 1_537_373_473_728)
        }
    }
}
