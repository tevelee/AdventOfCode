import AoC_2021
import Testing

private typealias CurrentPuzzle = AoC_2021_Day20

extension Year2021 {
    struct Day20 {
        private let example: Input = """
        ..#.#..#####.#.#.#.###.##.....###.##.#..###.####..#####..#....#..#..##..##
        #..######.###...####..#..#####..##..#.#####...##.#.#..#.##..#.#......#.###
        .######.###.####...#.##.##..#..#..#####.....#.#....###..#.##......#.....#.
        .#..#..##..#...##.######.####.####.#.#...#.......#..#.#.#...####.##.#.....
        .#..#...##.#.##..#...##.#.##..###.#......#.#.......#.#.#.####.###.##...#..
        ...####.#..#..#.##.#....##..#.####....##...##..#...#......#.#.......#.....
        ..##..####..#...#.#.#...##..#.#..###..#####........#..####......#..#

        #..#.
        #....
        ##..#
        ..#..
        ..###
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 35)
        }

        @Test
        func litCornerOfImageMovesAcrossDarkBackground() {
            let copyBottomRightPixel = String(repeating: ".#", count: 256)
            let problem = CurrentPuzzle(copyBottomRightPixel + "\n\n#")
            #expect(problem.solvePart1() == 1)
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 3351)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 5044)
            #expect(problem.solvePart2() == 18_074)
        }
    }
}
