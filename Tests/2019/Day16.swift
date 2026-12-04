import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day16
extension CurrentPuzzle: Puzzle {}

private struct Day16 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("80871224585914546619083218645595")
        #expect(problem.solvePart1() == "24176176")
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle("03036732577212944063491565474664")
        #expect(problem.solvePart2() == "84462026")
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == "70856418")
        #expect(problem.solvePart2() == "87766336")
    }
}
