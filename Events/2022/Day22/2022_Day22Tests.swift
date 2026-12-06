import AoC_2022
import Testing

private typealias CurrentPuzzle = AoC_2022_Day22

extension Year2022 {
    struct Day22 {
        private let example: Input = """
                ...#
                .#..
                #...
                ....
        ...#.......#
        ........#...
        ..#....#....
        ..........#.
                ...#....
                .....#..
                .#......
                ......#.

        10R5L5R10L4R5L5
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 6032)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 5031)
        }

        @Test
        func crossingAFoldedEdgeAndReturningRestoresTheTile() throws {
            // Cross the top face's right edge. The first turn faces a wall on the
            // destination face, so the second turn points back across the same edge.
            let problem = try CurrentPuzzle("""
              #.
              ..
            ....#.
            ......
              ..
              ..
              ..
              ..

            1R1R1
            """)
            #expect(problem.solvePart2() == 1_018) // Row 1, column 4, facing left.
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 56_372)
            #expect(problem.solvePart2() == 197_047)
        }
    }
}
