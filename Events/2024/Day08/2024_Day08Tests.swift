import AoC_2024
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2024_Day8

extension Year2024 {
    struct Day8 {
        private let example: Input = """
        ......#....#
        ...#....0...
        ....#0....#.
        ..#....0....
        ....0....#..
        .#....A.....
        ...#........
        #......#....
        ........A...
        .........A..
        ..........#.
        ..........#.
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 14)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("""
            T....#....
            ...T......
            .T....#...
            .........#
            ..#.......
            ..........
            ...#......
            ..........
            ....#.....
            ..........
            """)
            #expect(problem.solvePart2() == 9)
        }

        @Test
        func part2_intro2() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 34)
        }

        @Test
        func rectangularRoofIncludesAntinodesBeyondTheLastAntenna() throws {
            let problem = try CurrentPuzzle(".AA..")
            #expect(problem.solvePart1() == 2)
        }

        @Test
        func harmonicsIncludeTheTilesBetweenAntennas() throws {
            let problem = try CurrentPuzzle("""
            A....
            .....
            ....A
            """)
            #expect(problem.solvePart2() == 3)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 228)
            #expect(problem.solvePart2() == 766)
        }
    }
}
