import AoC_2021
import Testing

private typealias CurrentPuzzle = AoC_2021_Day5

extension Year2021 {
    struct Day5 {
        private let example: Input = """
        0,9 -> 5,9
        8,0 -> 0,8
        9,4 -> 3,4
        2,2 -> 2,1
        7,0 -> 7,4
        6,4 -> 2,0
        0,9 -> 2,9
        3,4 -> 1,4
        0,0 -> 8,8
        5,5 -> 8,2
        """

        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart1() == 5)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart2() == 12)
        }

        @Test
        func reversedDiagonalCrossesASinglePointVent() async throws {
            let problem = CurrentPuzzle("""
            1,1 -> -1,-1
            -1,-1 -> -1,-1
            """)
            #expect(try await problem.solvePart1() == 0)
            #expect(try await problem.solvePart2() == 1)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 7380)
            #expect(try await problem.solvePart2() == 21_373)
        }
    }
}
