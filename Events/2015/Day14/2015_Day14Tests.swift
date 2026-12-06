import AoC_2015
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2015_Day14

extension Year2015 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day14 {
        private let example: Input = """
        Comet can fly 14 km/s for 10 seconds, but then must rest for 127 seconds.
        Dancer can fly 16 km/s for 11 seconds, but then must rest for 162 seconds.
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1(seconds: 1000) == 1120)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2(seconds: 1000) == 689)
        }

        @Test
        func cometFlightAndRest() throws {
            let problem = try CurrentPuzzle("Comet can fly 14 km/s for 10 seconds, but then must rest for 127 seconds.")
            #expect([1, 10, 11, 12, 1000].map { problem.solvePart1(seconds: $0) } == [14, 140, 140, 140, 1120])
        }

        @Test
        func dancerFlightAndRest() throws {
            let problem = try CurrentPuzzle("Dancer can fly 16 km/s for 11 seconds, but then must rest for 162 seconds.")
            #expect([1, 10, 11, 12, 1000].map { problem.solvePart1(seconds: $0) } == [16, 160, 176, 176, 1056])
        }

        @Test
        func firstLeadChange() throws {
            let problem = try CurrentPuzzle(example)
            #expect([1, 139, 140].map { problem.solvePart2(seconds: $0) } == [1, 139, 139])
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(seconds: 2503) == 2696)
            #expect(problem.solvePart2(seconds: 2503) == 1084)
        }
    }
}
