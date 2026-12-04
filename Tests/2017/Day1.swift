import AoC_2017
import Testing

private typealias CurrentPuzzle = AoC_2017_Day1
extension CurrentPuzzle: Puzzle {}

private struct Day1 {
    @Test
    func part1_intro1() throws {
        let problem = try CurrentPuzzle("1122")
        #expect(problem.solvePart1() == 3)
    }

    @Test
    func part1_intro2() throws {
        let problem = try CurrentPuzzle("91212129")
        #expect(problem.solvePart1() == 9)
    }

    @Test
    func part2_intro1() throws {
        let problem = try CurrentPuzzle("1212")
        #expect(problem.solvePart2() == 6)
    }

    @Test
    func part2_intro2() throws {
        let problem = try CurrentPuzzle("123425")
        #expect(problem.solvePart2() == 4)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 1136)
        #expect(problem.solvePart2() == 1092)
    }
}
