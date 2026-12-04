import AoC_2017
import Testing

private typealias CurrentPuzzle = AoC_2017_Day9
extension CurrentPuzzle: Puzzle {}

private struct Day9 {
    @Test
    func part1_intro1() async throws {
        let problem = CurrentPuzzle("{{{}}}")
        #expect(try await problem.solvePart1() == 6)
    }

    @Test
    func part1_intro2() async throws {
        let problem = CurrentPuzzle("{{<!!>},{<!!>},{<!!>},{<!!>}}")
        #expect(try await problem.solvePart1() == 9)
    }

    @Test
    func part2_intro1() async throws {
        let problem = CurrentPuzzle("<random characters>")
        #expect(try await problem.solvePart2() == 17)
    }

    @Test
    func part2_intro2() async throws {
        let problem = CurrentPuzzle("<{!>}>")
        #expect(try await problem.solvePart2() == 2)
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle()
        #expect(try await problem.solvePart1() == 8337)
        #expect(try await problem.solvePart2() == 4330)
    }
}
