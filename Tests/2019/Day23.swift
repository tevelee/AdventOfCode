import AoC_2019
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2019_Day23
extension CurrentPuzzle: Puzzle {}

private struct Day23 {
    // Each computer sends (0, 42) to address 255, then polls its input forever.
    private let networkProgram: Input = "3,100,104,255,104,0,104,42,3,101,1105,1,8"

    @Test
    func firstPacketToNAT() throws {
        let problem = try CurrentPuzzle(networkProgram)
        #expect(problem.solvePart1() == 42)
    }

    @Test
    func repeatedDeliveryFromNAT() throws {
        let problem = try CurrentPuzzle(networkProgram)
        #expect(problem.solvePart2() == 42)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 16_685)
        #expect(problem.solvePart2() == 11_048)
    }
}
