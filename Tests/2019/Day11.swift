import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day11
extension CurrentPuzzle: Puzzle {}

private struct Day11 {
    @Test
    func part1_intro() throws {
        // Emit the seven paint/turn pairs from the worked example.
        let problem = try CurrentPuzzle("104,1,104,0,104,0,104,0,104,1,104,0,104,1,104,0,104,0,104,1,104,1,104,0,104,1,104,0,99")
        #expect(problem.solvePart1() == 6)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 2336)
        #expect(problem.solvePart2() == "UZAEKBLP")
    }
}
