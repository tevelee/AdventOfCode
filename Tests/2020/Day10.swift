import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day10
extension CurrentPuzzle: Puzzle {}

@Suite(.disabled("Puzzle solution pending"))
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

    private let largerExample: Input = """
    28
    33
    18
    42
    31
    14
    46
    20
    48
    47
    24
    23
    49
    45
    19
    38
    39
    11
    1
    32
    25
    35
    8
    17
    7
    9
    4
    2
    34
    10
    3
    """

    @Test
    func largerJoltageDifferences() async throws {
        let problem = CurrentPuzzle(largerExample)
        #expect(try await problem.solvePart1() == 220)
    }

    @Test
    func largerArrangementCount() async throws {
        let problem = CurrentPuzzle(largerExample)
        #expect(try await problem.solvePart2() == 19_208)
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle()
        #expect(try await problem.solvePart1() == 2775)
        #expect(try await problem.solvePart2() == 518_344_341_716_992)
    }
}
