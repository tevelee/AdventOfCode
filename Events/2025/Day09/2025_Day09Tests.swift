import AoC_2025
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2025_Day9

extension Year2025 {
    struct Day9 {
        private let example: Input = """
        7,1
        11,1
        11,7
        9,7
        9,5
        2,5
        2,3
        7,3
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 50)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 24)
        }

        @Test
        func part2_oneRowConnectsThreeSections() throws {
            let problem = try CurrentPuzzle("""
            0,0
            5,0
            5,1
            8,1
            8,0
            13,0
            13,1
            9,1
            9,2
            4,2
            4,1
            0,1
            """)
            #expect(problem.solvePart2() == 14)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 4_733_727_792)
            #expect(problem.solvePart2() == 1_566_346_198)
        }
    }
}
