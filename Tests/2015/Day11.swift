import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day11
extension CurrentPuzzle: Puzzle {}

private struct Day11 {
    @Test
    func part1_intro1() throws {
        let problem = try CurrentPuzzle("abcdefgh")
        #expect(problem.solvePart1() == "abcdffaa")
    }

    @Test
    func part1_intro2() throws {
        let problem = try CurrentPuzzle("ghijklmn")
        #expect(problem.solvePart1() == "ghjaabcc")
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == "cqjxxyzz")
        #expect(problem.solvePart2() == "cqkaabcc")
    }
}
