import AoC_2017
import Testing

private typealias CurrentPuzzle = AoC_2017_Day17

extension Year2017 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day17 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("3")
            #expect(problem.solvePart1() == 638)
        }

        @Test
        func part2_afterNineInsertions() throws {
            let problem = try CurrentPuzzle("3")
            #expect(problem.solvePart2(insertions: 9) == 9)
        }

        @Test
        func firstNineInsertions() throws {
            let problem = try CurrentPuzzle("3")
            #expect((0...9).map { problem.buffer(after: $0) } == [
                [0], [0, 1], [0, 2, 1], [0, 2, 3, 1], [0, 2, 4, 3, 1], [0, 5, 2, 4, 3, 1],
                [0, 5, 2, 4, 3, 6, 1], [0, 5, 7, 2, 4, 3, 6, 1], [0, 5, 7, 2, 4, 3, 8, 6, 1],
                [0, 9, 5, 7, 2, 4, 3, 8, 6, 1],
            ])
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 1547)
            #expect(problem.solvePart2(insertions: 50_000_000) == 31_154_878)
        }
    }
}
