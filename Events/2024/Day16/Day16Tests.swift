import AoC_2024
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2024_Day16
extension CurrentPuzzle: Puzzle {}

private struct Day16 {
    private let smallExample: Input = """
    ###############
    #.......#....E#
    #.#.###.#.###.#
    #.....#.#...#.#
    #.###.#####.#.#
    #.#.#.......#.#
    #.#.#####.###.#
    #...........#.#
    ###.#.#####.#.#
    #...#.....#.#.#
    #.#.#.###.#.#.#
    #.....#...#.#.#
    #.###.#.#.#.#.#
    #S..#.....#...#
    ###############
    """

    private let largeExample: Input = """
    #################
    #...#...#...#..E#
    #.#.#.#.#.#.#.#.#
    #.#.#.#...#...#.#
    #.#.#.#.###.#.#.#
    #...#.#.#.....#.#
    #.#.#.#.#.#####.#
    #.#...#.#.#.....#
    #.#.#####.#.###.#
    #.#.#.......#...#
    #.#.###.#####.###
    #.#.#...#.....#.#
    #.#.#.#####.###.#
    #.#.#.........#.#
    #.#.#.#########.#
    #S#.............#
    #################
    """

    @Test
    func part1_small() throws {
        let problem = try CurrentPuzzle(smallExample)
        #expect(problem.solvePart1() == 7_036)
    }

    @Test
    func part1_large() throws {
        let problem = try CurrentPuzzle(largeExample)
        #expect(problem.solvePart1() == 11_048)
    }

    @Test
    func part2_small() throws {
        let problem = try CurrentPuzzle(smallExample)
        #expect(problem.solvePart2() == 45)
    }

    @Test
    func part2_large() throws {
        let problem = try CurrentPuzzle(largeExample)
        #expect(problem.solvePart2() == 64)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 123_540)
        #expect(problem.solvePart2() == 665)
    }
}
