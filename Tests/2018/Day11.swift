import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day11
extension CurrentPuzzle: Puzzle {}

private struct Day11 {
    @Test
    func part1_intro1() throws {
        let problem = try CurrentPuzzle("18")
        #expect(problem.solvePart1() == "33,45")
    }

    @Test
    func part1_intro2() throws {
        let problem = try CurrentPuzzle("42")
        #expect(problem.solvePart1() == "21,61")
    }

    @Test
    func part2_intro1() throws {
        let problem = try CurrentPuzzle("18")
        #expect(problem.solvePart2() == "90,269,16")
    }

    @Test
    func part2_intro2() throws {
        let problem = try CurrentPuzzle("42")
        #expect(problem.solvePart2() == "232,251,12")
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == "235,38")
        #expect(problem.solvePart2() == "233,146,13")
    }
}
