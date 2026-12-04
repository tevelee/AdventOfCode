import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day6
extension CurrentPuzzle: Puzzle {}

private struct Day6 {
    @Test
    func part1_intro1() async throws {
        let problem = CurrentPuzzle("turn on 0,0 through 999,999")
        #expect(try await problem.solvePart1() == 1_000_000)
    }

    @Test
    func part1_intro2() async throws {
        let problem = CurrentPuzzle("toggle 0,0 through 999,0")
        #expect(try await problem.solvePart1() == 1000)
    }

    @Test
    func part2_intro1() async throws {
        let problem = CurrentPuzzle("turn on 0,0 through 0,0")
        #expect(try await problem.solvePart2() == 1)
    }

    @Test
    func part2_intro2() async throws {
        let problem = CurrentPuzzle("toggle 0,0 through 999,999")
        #expect(try await problem.solvePart2() == 2_000_000)
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle()
        #expect(try await problem.solvePart1() == 543_903)
        #expect(try await problem.solvePart2() == 14_687_245)
    }
}
