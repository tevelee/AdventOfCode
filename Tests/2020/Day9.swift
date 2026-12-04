import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day9
extension CurrentPuzzle: Puzzle {}

private struct Day9 {
    private let example: Input = """
    35
    20
    15
    25
    47
    40
    62
    55
    65
    95
    102
    117
    150
    182
    127
    219
    299
    277
    309
    576
    """

    @Test
    func part1_intro() async throws {
        let problem = CurrentPuzzle(example, preambleLength: 5)
        #expect(try await problem.solvePart1() == 127)
    }

    @Test
    func part2_intro() async throws {
        let problem = CurrentPuzzle(example, preambleLength: 5)
        #expect(try await problem.solvePart2() == 62)
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle()
        #expect(try await problem.solvePart1() == 1_309_761_972)
        #expect(try await problem.solvePart2() == 177_989_832)
    }
}
