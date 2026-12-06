import AoC_2017
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2017_Day19

extension Year2017 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day19 {
        private let example: Input = """
             |         \u{20}
             |  +--+   \u{20}
             A  |  C   \u{20}
         F---|----E|--+\u{20}
             |  |  |  D\u{20}
             +B-+  +--+\u{20}
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == "ABCDEF")
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 38)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == "VEBTPXCHLI")
            #expect(problem.solvePart2() == 18_702)
        }
    }
}
