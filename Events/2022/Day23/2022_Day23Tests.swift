import AoC_2022
import Testing

private typealias CurrentPuzzle = AoC_2022_Day23

extension Year2022 {
    struct Day23 {
        private let smallExample: Input = """
        .....
        ..##.
        ..#..
        .....
        ..##.
        .....
        """

        private let largeExample: Input = """
        ....#..
        ..###.#
        #...#.#
        .#...##
        #.###..
        ##.#.##
        .#..#..
        """

        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle(smallExample)
            #expect(problem.solvePart1() == 25)
        }

        @Test
        func part2_intro1() throws {
            let problem = try CurrentPuzzle(smallExample)
            #expect(problem.solvePart2() == 4)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle(largeExample)
            #expect(problem.solvePart1() == 110)
        }

        @Test
        func part2_intro2() throws {
            let problem = try CurrentPuzzle(largeExample)
            #expect(problem.solvePart2() == 20)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 4208)
            #expect(problem.solvePart2() == 1016)
        }
    }
}
