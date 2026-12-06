import AoC_2017
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2017_Day22

extension Year2017 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day22 {
        private let example: Input = """
        ..#
        #..
        ...
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1(bursts: 70) == 41)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2(bursts: 100) == 26)
        }

        @Test
        func firstSevenBursts() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1(bursts: 7) == 5)
        }

        @Test
        func tenThousandBursts() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1(bursts: 10_000) == 5587)
        }

        @Test
        func tenMillionBursts() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2(bursts: 10_000_000) == 2_511_944)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(bursts: 10_000) == 5406)
            #expect(problem.solvePart2(bursts: 10_000_000) == 2_511_640)
        }
    }
}
