import AoC_2024
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2024_Day19

extension Year2024 {
    struct Day19 {
        private let example: Input = """
        r, wr, b, g, bwu, rb, gb, br

        brwrr
        bggr
        gbbr
        rrbgbr
        ubwu
        bwurrg
        brgr
        bbrgwb
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 6)
        }

        @Test
        func part2_overlappingAndRepeatedTowels() throws {
            let problem = try CurrentPuzzle("""
            r, r, rr

            rr
            """)
            #expect(problem.solvePart2() == 5)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 16)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 276)
            #expect(problem.solvePart2() == 681_226_908_011_510)
        }
    }
}
