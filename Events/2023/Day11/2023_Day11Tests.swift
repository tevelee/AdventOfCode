import AoC_2023
import Testing

private typealias CurrentPuzzle = AoC_2023_Day11

extension Year2023 {
    struct Day11 {
        private let example: Input = """
        ...#......
        .......#..
        #.........
        ..........
        ......#...
        .#........
        .........#
        ..........
        .......#..
        #...#.....
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solve(expansionSize: 2) == 374)
        }

        @Test
        func part2_intro1() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solve(expansionSize: 10) == 1030)
        }

        @Test
        func part2_intro2() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solve(expansionSize: 100) == 8410)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solve(expansionSize: 2) == 9_522_407)
            #expect(problem.solve(expansionSize: 1_000_000) == 544_723_432_977)
        }
    }
}
