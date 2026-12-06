import AoC_2023
import Testing

private typealias CurrentPuzzle = AoC_2023_Day7

extension Year2023 {
    struct Day7 {
        private let example: Input = """
        32T3K 765
        T55J5 684
        KK677 28
        KTJJT 220
        QQQJA 483
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 6440)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 5905)
        }

        @Test
        func jokersImproveTheCategoryButStayLowInTieBreaks() throws {
            let problem = try CurrentPuzzle("""
            J2233 10
            22234 1
            22333 100
            22222 10000
            JJJJJ 1000
            """)
            #expect(problem.solvePart2() == 54_321)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 249_638_405)
            #expect(problem.solvePart2() == 249_776_650)
        }
    }
}
