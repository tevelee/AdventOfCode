import AoC_2019
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2019_Day15
extension CurrentPuzzle: Puzzle {}

private struct Day15 {
    // The oxygen system is one step north of the start. All other exits are walls.
    private let twoRooms: Input = "3,100,1005,101,21,1008,100,1,102,1006,102,37,1101,1,0,101,104,2,1105,1,0,1008,100,2,102,1006,102,37,1101,0,0,101,104,1,1105,1,0,104,0,1105,1,0"

    @Test
    func distanceToOxygen() throws {
        let problem = try CurrentPuzzle(twoRooms)
        #expect(problem.solvePart1() == 1)
    }

    @Test
    func minutesToFillBothRooms() throws {
        let problem = try CurrentPuzzle(twoRooms)
        #expect(problem.solvePart2() == 1)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 218)
        #expect(problem.solvePart2() == 544)
    }
}
