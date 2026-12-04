import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day18
extension CurrentPuzzle: Puzzle {}

private struct Day18 {
    @Test
    func part1_intro1() async throws {
        let problem = CurrentPuzzle("1 + 2 * 3 + 4 * 5 + 6")
        #expect(try await problem.solvePart1() == 71)
    }

    @Test
    func part1_intro2() async throws {
        let problem = CurrentPuzzle("2 * 3 + (4 * 5)")
        #expect(try await problem.solvePart1() == 26)
    }

    @Test
    func part2_intro1() async throws {
        let problem = CurrentPuzzle("1 + 2 * 3 + 4 * 5 + 6")
        #expect(try await problem.solvePart2() == 231)
    }

    @Test
    func part2_intro2() async throws {
        let problem = CurrentPuzzle("2 * 3 + (4 * 5)")
        #expect(try await problem.solvePart2() == 46)
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle()
        #expect(try await problem.solvePart1() == 67_800_526_776_934)
        #expect(try await problem.solvePart2() == 340_789_638_435_483)
    }
}
