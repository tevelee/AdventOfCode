import AoC_2025
import PuzzleTestSupport
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2025_Day6

private struct Day6 {
    private let example: Input = """
    123 328  51 64\u{20}
     45 64  387 23\u{20}
      6 98  215 314
    *   +   *   +\u{20}\u{20}
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 4_277_556)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 3_263_827)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 5_361_735_137_219)
        #expect(problem.solvePart2() == 11_744_693_538_946)
    }
}
