import AoC_2018
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2018_Day22

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day22 {
        private let example: Input = """
        depth: 510
        target: 10,10
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 114)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 45)
        }

        @Test
        func exampleErosionLevels() throws {
            let problem = try CurrentPuzzle(example)
            let coordinates = [(0, 0), (1, 0), (0, 1), (1, 1), (10, 10)]
            #expect(coordinates.map { problem.erosionLevel(x: $0.0, y: $0.1) } == [510, 17_317, 8415, 1805, 510])
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 5637)
            #expect(problem.solvePart2() == 969)
        }
    }
}
