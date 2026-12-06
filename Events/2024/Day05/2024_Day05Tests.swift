import AoC_2024
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2024_Day5

extension Year2024 {
    struct Day5 {
        private let example: Input = """
        47|53
        97|13
        97|61
        97|47
        75|29
        61|13
        75|53
        29|13
        97|29
        53|29
        61|53
        97|53
        61|29
        47|13
        75|47
        97|75
        47|61
        75|61
        47|29
        75|13
        53|13

        75,47,61,53,29
        97,61,53,29,13
        75,29,13
        75,97,47,61,53
        61,13,29
        97,13,75,29,47
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 143)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 123)
        }

        @Test
        func repairFollowsIndirectPrecedence() throws {
            let problem = try CurrentPuzzle("""
            1|2
            2|3
            3|4
            4|5

            3,1,5,4,2
            """)
            #expect(problem.solvePart2() == 3)
        }

        @Test
        func repairKeepsPagesWithoutOrderingRules() throws {
            let problem = try CurrentPuzzle("""
            1|3

            3,4,2,1,5
            """)
            #expect(problem.solvePart2() == 1)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 5_991)
            #expect(problem.solvePart2() == 5_479)
        }
    }
}
