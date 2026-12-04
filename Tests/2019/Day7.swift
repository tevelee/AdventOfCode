import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day7
extension CurrentPuzzle: Puzzle {}

private struct Day7 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("3,15,3,16,1002,16,10,16,1,16,15,15,4,15,99,0,0")
        #expect(problem.solvePart1() == 43_210)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle("3,26,1001,26,-4,26,3,27,1002,27,2,27,1,27,26,27,4,27,1001,28,-1,28,1005,28,6,99,0,0,5")
        #expect(problem.solvePart2() == 139_629_729)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 118_936)
        #expect(problem.solvePart2() == 57_660_948)
    }
}
