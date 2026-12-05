import AoC_2023
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2023_Day2

private struct Day2 {
    private let example: Input = """
    Game 1: 3 blue, 4 red; 1 red, 2 green, 6 blue; 2 green
    Game 2: 1 blue, 2 green; 3 green, 4 blue, 1 red; 1 green, 1 blue
    Game 3: 8 green, 6 blue, 20 red; 5 blue, 4 red, 13 green; 5 green, 1 red
    Game 4: 1 green, 3 red, 6 blue; 3 green, 6 red; 3 green, 15 blue, 14 red
    Game 5: 6 red, 1 blue, 3 green; 2 blue, 1 red, 2 green
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 8)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 2286)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 2551)
        #expect(problem.solvePart2() == 62_811)
    }
}
