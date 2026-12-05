import AoC_2023
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2023_Day14

private struct Day14 {
    private let example: Input = """
    O....#....
    O.OO#....#
    .....##...
    OO.#O....O
    .O.....O#.
    O.#..O.#.#
    ..O..#O..O
    .......O..
    #....###..
    #OO..#....
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 136)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 64)
    }

    @Test
    func part2_sameLoadFromDifferentRockPositions() throws {
        let problem = try CurrentPuzzle("""
        ....
        .#OO
        ..#O
        """)
        #expect(problem.solvePart2() == 6)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 107_142)
        #expect(problem.solvePart2() == 104_815)
    }
}
