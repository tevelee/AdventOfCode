import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day21
extension CurrentPuzzle: Puzzle {}

private struct Day21 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("""
        swap position 4 with position 0
        swap letter d with letter b
        reverse positions 0 through 4
        rotate left 1 step
        move position 1 to position 4
        move position 3 to position 0
        rotate based on position of letter b
        rotate based on position of letter d
        """)
        #expect(problem.solvePart1(password: "abcde") == "decab")
    }

    @Test
    func part2_undoSwap() throws {
        let problem = try CurrentPuzzle("swap position 4 with position 0")
        #expect(problem.solvePart2(scrambled: "ebcda") == "abcde")
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == "cbeghdaf")
        #expect(problem.solvePart2() == "bacdefgh")
    }
}
