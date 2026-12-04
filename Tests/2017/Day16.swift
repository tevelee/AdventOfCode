import AoC_2017
import Testing

private typealias CurrentPuzzle = AoC_2017_Day16
extension CurrentPuzzle: Puzzle {}

private struct Day16 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("s1,x3/4,pe/b")
        #expect(problem.solvePart1(programs: "abcde") == "baedc")
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle("s1,x3/4,pe/b")
        #expect(problem.solvePart2(programs: "abcde", dances: 2) == "ceadb")
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == "ionlbkfeajgdmphc")
        #expect(problem.solvePart2() == "fdnphiegakolcmjb")
    }
}
