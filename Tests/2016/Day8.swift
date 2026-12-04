import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day8
extension CurrentPuzzle: Puzzle {}

private struct Day8 {
    @Test
    func part1_intro() async throws {
        let problem = CurrentPuzzle("""
        rect 3x2
        rotate column x=1 by 1
        rotate row y=0 by 4
        rotate column x=1 by 1
        """)
        #expect(try await problem.solvePart1(width: 7, height: 3) == 6)
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle()
        #expect(try await problem.solvePart1() == 123)
        #expect(try await problem.solvePart2() == "AFBUPZBJPS")
    }
}
