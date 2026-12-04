import AoC_2023
import Testing

private typealias CurrentPuzzle = AoC_2023_Day21
extension CurrentPuzzle: Puzzle {}

private struct Day21 {
    private let example: Input = #"""
    ...........
    .....###.#.
    .###.##..#.
    ..#.#...#..
    ....#.#....
    .##..S####.
    .##..#...#.
    .......##..
    .##.#.####.
    .##..##.##.
    ...........
    """#

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1(steps: 6) == 16)
    }

    @Test
    func part2_intro1() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2(steps: 6) == 16)
    }

    @Test
    func part2_intro2() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2(steps: 10) == 50)
    }

    @Test
    func part2_intro3() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2(steps: 50) == 1594)
    }

    @Test
    func part2_intro4() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2(steps: 100) == 6536)
    }

    @Test
    func part2_intro5() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2(steps: 500) == 167_004)
    }

    @Test
    func part2_intro6() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2(steps: 1000) == 668_697)
    }

    @Test
    func part2_intro7() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2(steps: 5000) == 16_733_044)
    }

    @Test(.tags(.live), .disabled("Live search is expensive"))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1(steps: 64) == 3605)
        #expect(problem.solvePart2(steps: 26_501_365) == 596_734_624_269_210)
    }
}
