import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day9
extension CurrentPuzzle: Puzzle {}

private struct Day9 {
    @Test
    func part1_intro1() throws {
        let problem = try CurrentPuzzle("1102,34915192,34915192,7,4,7,99,0")
        #expect(problem.solvePart1() == 1_219_070_632_396_864)
    }

    @Test
    func part1_intro2() throws {
        let problem = try CurrentPuzzle("104,1125899906842624,99")
        #expect(problem.solvePart1() == 1_125_899_906_842_624)
    }

    @Test
    func part2_reportsBoostMode() throws {
        let problem = try CurrentPuzzle("109,10,203,0,204,0,99")
        #expect(problem.solvePart2() == 2)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 3_013_554_615)
        #expect(problem.solvePart2() == 50_158)
    }
}
