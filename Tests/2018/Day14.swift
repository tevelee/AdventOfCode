import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day14
extension CurrentPuzzle: Puzzle {}

private struct Day14 {
    @Test
    func part1_intro1() throws {
        let problem = try CurrentPuzzle("9")
        #expect(problem.solvePart1() == "5158916779")
    }

    @Test
    func part1_intro2() throws {
        let problem = try CurrentPuzzle("5")
        #expect(problem.solvePart1() == "0124515891")
    }

    @Test
    func part2_intro1() throws {
        let problem = try CurrentPuzzle("51589")
        #expect(problem.solvePart2() == 9)
    }

    @Test
    func part2_intro2() throws {
        let problem = try CurrentPuzzle("01245")
        #expect(problem.solvePart2() == 5)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == "1342316410")
        #expect(problem.solvePart2() == 20_235_230)
    }
}
