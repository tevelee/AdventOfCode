import AoC_2015
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2015_Day8
extension CurrentPuzzle: Puzzle {}

private struct Day8 {
    private let example: Input = #"""
    ""
    "abc"
    "aaa\"aaa"
    "\x27"
    """#

    @Test
    func part1_intro() async throws {
        let problem = CurrentPuzzle(example)
        #expect(try await problem.solvePart1() == 12)
    }

    @Test
    func part2_intro() async throws {
        let problem = CurrentPuzzle(example)
        #expect(try await problem.solvePart2() == 19)
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle()
        #expect(try await problem.solvePart1() == 1371)
        #expect(try await problem.solvePart2() == 2117)
    }
}
