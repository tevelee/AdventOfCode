import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day10
extension CurrentPuzzle: Puzzle {}

private struct Day10 {
    private let example: Input = """
    16
    10
    15
    5
    1
    11
    7
    19
    6
    12
    4
    """

    @Test
    func part1_intro() async throws {
        let problem = CurrentPuzzle(example)
        #expect(try await problem.solvePart1() == 35)
    }

    @Test
    func part2_intro() async throws {
        let problem = CurrentPuzzle(example)
        #expect(try await problem.solvePart2() == 8)
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle()
        #expect(try await problem.solvePart1() == 2775)
        #expect(try await problem.solvePart2() == 518_344_341_716_992)
    }
}
