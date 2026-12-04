import AoC_2021
import Testing

private typealias CurrentPuzzle = AoC_2021_Day24
extension CurrentPuzzle: Puzzle {}

private struct Day24 {
    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle()
        #expect(try await problem.solvePart1() == 99_911_993_949_684)
        #expect(try await problem.solvePart2() == 62_911_941_716_111)
    }
}
