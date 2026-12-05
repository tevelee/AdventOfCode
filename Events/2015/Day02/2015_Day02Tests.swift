import AoC_2015
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2015_Day2

@Suite(.disabled("Puzzle solution pending"))
private struct Day2 {
    @Test
    func part1_intro1() async throws {
        let problem = CurrentPuzzle("2x3x4")
        #expect(try await problem.solvePart1() == 58)
    }

    @Test
    func part1_intro2() async throws {
        let problem = CurrentPuzzle("1x1x10")
        #expect(try await problem.solvePart1() == 43)
    }

    @Test
    func part2_intro1() async throws {
        let problem = CurrentPuzzle("2x3x4")
        #expect(try await problem.solvePart2() == 34)
    }

    @Test
    func part2_intro2() async throws {
        let problem = CurrentPuzzle("1x1x10")
        #expect(try await problem.solvePart2() == 14)
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(try await problem.solvePart1() == 1_588_178)
        #expect(try await problem.solvePart2() == 3_783_758)
    }
}
