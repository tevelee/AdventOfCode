import AoC_2019
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2019_Day22
extension CurrentPuzzle: Puzzle {}

private struct Day22 {
    private let example: Input = """
    deal with increment 7
    deal into new stack
    deal into new stack
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1(deckSize: 10, card: 3) == 1)
    }

    @Test
    func part2_cardAtPosition() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2(deckSize: 10, repetitions: 1, position: 1) == 3)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 2604)
        #expect(problem.solvePart2() == 79_608_410_258_462)
    }
}
