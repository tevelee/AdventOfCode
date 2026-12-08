import AoC_2023
import Testing

private typealias CurrentPuzzle = AoC_2023_Day24

extension Year2023 {
    struct Day24 {
        private let example: Input = #"""
        19, 13, 30 @ -2,  1, -2
        18, 19, 22 @ -1, -1, -2
        20, 25, 34 @ -2, -2, -4
        12, 31, 28 @ -1, -2, -1
        20, 19, 15 @  1, -5, -3
        """#

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1(7...27) == 2)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 24 + 13 + 10)
        }

        @Test
        func part2_threeHailstonesWithFractionalCollisionTimes() throws {
            let problem = try CurrentPuzzle("""
            11, 22, 30 @ -1, -2,  3
            10, 23, 39 @  1,  0, -3
            20, 20, 35 @ -3,  2,  1
            """)
            #expect(problem.solvePart2() == 10 + 20 + 30)
        }

        @Test
        func part2_coplanarPathsDetermineTheRockTogether() throws {
            let problem = try CurrentPuzzle("""
            8, 21, 30 @ 3, 1, 0
            14, 16, 30 @ -1, 4, 0
            7, 32, 30 @ 2, -2, 0
            14, 32, 30 @ 0, -1, 0
            30, 30, 30 @ -3, 0, 0
            """)
            #expect(problem.solvePart2() == 60)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            let range: ClosedRange<Double> = 200_000_000_000_000...400_000_000_000_000
            #expect(problem.solvePart1(range) == 18_184)
            #expect(problem.solvePart2() == 149_412_455_352_770 + 174_964_385_672_289 + 233_413_147_425_100)
        }
    }
}
