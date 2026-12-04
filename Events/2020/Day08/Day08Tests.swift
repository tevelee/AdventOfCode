import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day8
extension CurrentPuzzle: Puzzle {}

@Suite(.disabled("Puzzle solution pending"))
private struct Day8 {
    private let example: Input = """
    nop +0
    acc +1
    jmp +4
    acc +3
    jmp -3
    acc -99
    acc +1
    jmp -4
    acc +6
    """

    @Test
    func part1_intro() async throws {
        let problem = CurrentPuzzle(example)
        #expect(try await problem.solvePart1() == 5)
    }

    @Test
    func part2_intro() async throws {
        let problem = CurrentPuzzle(example)
        #expect(try await problem.solvePart2() == 8)
    }

    @Test
    func accumulatorInstruction() async throws {
        let problem = CurrentPuzzle("acc +7\njmp -1")
        #expect(try await problem.solvePart1() == 7)
    }

    @Test
    func relativeJumps() async throws {
        let problem = CurrentPuzzle("jmp +2\nacc +1\njmp +1\nacc +7\njmp -4")
        #expect(try await problem.solvePart1() == 7)
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle()
        #expect(try await problem.solvePart1() == 1867)
        #expect(try await problem.solvePart2() == 1303)
    }
}
