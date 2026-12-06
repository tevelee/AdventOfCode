import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day8

extension Year2020 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day8 {
        private let example: Input = """
        nop +0
        acc +1
        jmp +4
        acc +3
        jmp -3
        acc -99
        acc +1
        jmp -4
        acc +6
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 5)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 8)
        }

        @Test
        func accumulatorInstruction() throws {
            let problem = try CurrentPuzzle("acc +7\njmp -1")
            #expect(problem.solvePart1() == 7)
        }

        @Test
        func relativeJumps() throws {
            let problem = try CurrentPuzzle("jmp +2\nacc +1\njmp +1\nacc +7\njmp -4")
            #expect(problem.solvePart1() == 7)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 1867)
            #expect(problem.solvePart2() == 1303)
        }
    }
}
