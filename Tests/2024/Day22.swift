import AoC_2024
import Testing

private typealias CurrentPuzzle = AoC_2024_Day22
extension CurrentPuzzle: Puzzle {}

private struct Day22 {
    @Test
    func part1_intro() async throws {
        let problem = CurrentPuzzle("""
        1
        10
        100
        2024
        """)
        #expect(try await problem.solvePart1() == 37_327_623)
    }

    @Test
    func part2_intro() async throws {
        let problem = CurrentPuzzle("""
        1
        2
        3
        2024
        """)
        #expect(try await problem.solvePart2() == 23)
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle()
        #expect(try await problem.solvePart1() == 19_927_218_456)
        #expect(try await problem.solvePart2() == 2_189)
    }
}
