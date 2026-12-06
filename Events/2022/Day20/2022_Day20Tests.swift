import AoC_2022
import Testing

private typealias CurrentPuzzle = AoC_2022_Day20

extension Year2022 {
    struct Day20 {
        private let example: Input = """
        1
        2
        -3
        3
        -2
        0
        4
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 3)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 1_623_178_306)
        }

        @Test
        func equalNumbersKeepTheirOriginalTurns() throws {
            let problem = try CurrentPuzzle("""
            0
            -2
            -2
            4
            1
            -1
            7
            """)
            #expect(problem.solvePart1() == 10)
            #expect(problem.solvePart2() == 9_739_069_836)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 13_883)
            #expect(problem.solvePart2() == 19_185_967_576_920)
        }
    }
}
