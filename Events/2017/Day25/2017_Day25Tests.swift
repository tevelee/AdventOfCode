import AoC_2017
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2017_Day25

@Suite(.disabled("Puzzle solution pending"))
private struct Day25 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("""
        Begin in state A.
        Perform a diagnostic checksum after 6 steps.

        In state A:
          If the current value is 0:
            - Write the value 1.
            - Move one slot to the right.
            - Continue with state B.
          If the current value is 1:
            - Write the value 0.
            - Move one slot to the left.
            - Continue with state B.

        In state B:
          If the current value is 0:
            - Write the value 1.
            - Move one slot to the left.
            - Continue with state A.
          If the current value is 1:
            - Write the value 1.
            - Move one slot to the right.
            - Continue with state A.
        """)
        #expect(problem.solvePart1() == 3)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 2794)
    }
}
