import AoC_2017
import Testing

private typealias CurrentPuzzle = AoC_2017_Day21
extension CurrentPuzzle: Puzzle {}

@Suite(.disabled("Puzzle solution pending"))
private struct Day21 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("""
        ../.# => ##./#../...
        .#./..#/### => #..#/..../..../#..#
        """)
        #expect(problem.solvePart1(iterations: 2) == 12)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle("""
        ../.# => ##./#../...
        .#./..#/### => #..#/..../..../#..#
        """)
        #expect(problem.solvePart2(iterations: 1) == 4)
        #expect(problem.solvePart2(iterations: 2) == 12)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1(iterations: 5) == 120)
        #expect(problem.solvePart2(iterations: 18) == 2_204_099)
    }
}
