import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day17
extension CurrentPuzzle: Puzzle {}

private struct Day17 {
    @Test
    func cameraReportsOneIntersection() throws {
        // The camera prints ".#.", "###", ".#^". The intersection is at (1, 1).
        let problem = try CurrentPuzzle("104,46,104,35,104,46,104,10,104,35,104,35,104,35,104,10,104,46,104,35,104,94,104,10,99")
        #expect(problem.solvePart1() == 1)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 9544)
        #expect(problem.solvePart2() == 1_499_679)
    }
}
