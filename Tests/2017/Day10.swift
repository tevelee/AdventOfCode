import AoC_2017
import Testing

private typealias CurrentPuzzle = AoC_2017_Day10
extension CurrentPuzzle: Puzzle {}

private struct Day10 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("3,4,1,5")
        #expect(problem.solvePart1(listSize: 5) == 12)
    }

    @Test
    func part2_intro1() throws {
        let problem = try CurrentPuzzle("")
        #expect(problem.solvePart2() == "a2582a3a0e66e6e86e3812dcb672a272")
    }

    @Test
    func part2_intro2() throws {
        let problem = try CurrentPuzzle("AoC 2017")
        #expect(problem.solvePart2() == "33efeb34ea91902bb2f59c9920caa6cd")
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 3770)
        #expect(problem.solvePart2() == "a9d0e68649d0174c8756a59ba21d4dc6")
    }
}
