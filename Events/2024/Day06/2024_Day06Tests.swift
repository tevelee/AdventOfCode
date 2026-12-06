import AoC_2024
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2024_Day6

extension Year2024 {
    struct Day6 {
        private let example: Input = """
        ....#.....
        .........#
        ..........
        ..#.......
        .......#..
        ..........
        .#..^.....
        ........#.
        #.........
        ......#...
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 41)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 6)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 5_208)
            #expect(problem.solvePart2() == 1_972)
        }
    }
}
