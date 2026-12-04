import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day20
extension CurrentPuzzle: Puzzle {}

private struct Day20 {
    @Test
    func part1_intro1() throws {
        let problem = try CurrentPuzzle("^WNE$")
        #expect(problem.solvePart1() == 3)
    }

    @Test
    func part1_intro2() throws {
        let problem = try CurrentPuzzle("^ENWWW(NEEE|SSE(EE|N))$")
        #expect(problem.solvePart1() == 10)
    }

    @Test
    func part2_roomsBeyondThreshold() throws {
        let problem = try CurrentPuzzle("^WNE$")
        #expect(problem.solvePart2(minimumDoors: 2) == 2)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 3872)
        #expect(problem.solvePart2() == 8600)
    }
}
