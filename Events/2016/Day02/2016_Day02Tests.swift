import AoC_2016
import PuzzleTestSupport
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2016_Day2

@Suite(.disabled("Puzzle solution pending"))
private struct Day2 {
    private let example: Input = """
    ULL
    RRDDD
    LURDL
    UUUUD
    """

    @Test
    func part1_intro() async throws {
        let problem = CurrentPuzzle(example)
        #expect(try await problem.solvePart1() == "1985")
    }

    @Test
    func part2_intro() async throws {
        let problem = CurrentPuzzle(example)
        #expect(try await problem.solvePart2() == "5DB3")
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(try await problem.solvePart1() == "76792")
        #expect(try await problem.solvePart2() == "A7AC3")
    }
}
