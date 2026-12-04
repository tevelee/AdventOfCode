import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day25
extension CurrentPuzzle: Puzzle {}

private struct Day25 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("To continue, please consult the code grid in the manual.  Enter the code at row 6, column 6.")
        #expect(problem.solvePart1() == 27_995_004)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 19_980_801)
    }
}
