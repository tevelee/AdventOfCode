import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day1
extension CurrentPuzzle: Puzzle {}

private struct Day1 {
    private let example: Input = """
    1721
    979
    366
    299
    675
    1456
    """

    @Test
    func part1_intro() async throws {
        let problem = CurrentPuzzle(example)
        #expect(try await problem.solvePart1() == 514_579)
    }

    @Test
    func part2_intro() async throws {
        let problem = CurrentPuzzle(example)
        #expect(try await problem.solvePart2() == 241_861_950)
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle()
        #expect(try await problem.solvePart1() == 1_007_331)
        #expect(try await problem.solvePart2() == 48_914_340)
    }
}
