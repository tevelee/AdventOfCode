import AoC_2023
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2023_Day12

private struct Day12 {
    private let example: Input = """
    ???.### 1,1,3
    .??..??...?##. 1,1,3
    ?#?#?#?#?#?#?#? 1,3,1,6
    ????.#...#... 4,1,1
    ????.######..#####. 1,6,5
    ?###???????? 3,2,1
    """

    @Test
    func part1_intro() async throws {
        let problem = CurrentPuzzle(example)
        #expect(try await problem.solvePart1() == 21)
    }

    @Test
    func part2_intro() async throws {
        let problem = CurrentPuzzle(example)
        #expect(try await problem.solvePart2() == 525_152)
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(try await problem.solvePart1() == 7653)
        #expect(try await problem.solvePart2() == 60_681_419_004_564)
    }
}
