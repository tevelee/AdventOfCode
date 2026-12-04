import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day2
extension CurrentPuzzle: Puzzle {}

private struct Day2 {
    @Test
    func part1_intro1() throws {
        let problem = try CurrentPuzzle("1,0,0,0,99")
        #expect(problem.solvePart1(noun: 0, verb: 0) == 2)
    }

    @Test
    func part1_intro2() throws {
        let problem = try CurrentPuzzle("1,9,10,3,2,3,11,0,99,30,40,50")
        #expect(problem.solvePart1(noun: 9, verb: 10) == 3500)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 2_782_414)
        #expect(problem.solvePart2() == 9820)
    }
}
