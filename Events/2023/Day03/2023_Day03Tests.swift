import AoC_2023
import Testing

private typealias CurrentPuzzle = AoC_2023_Day3

extension Year2023 {
    struct Day3 {
        private let example: Input = """
        467..114..
        ...*......
        ..35..633.
        ......#...
        617*......
        .....+.58.
        ..592.....
        ......755.
        ...$.*....
        .664.598..
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 4361)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 467_835)
        }

        @Test
        func part2_gearTouchesBothDigitsOfEachNumber() throws {
            let problem = try CurrentPuzzle("12.\n.*.\n.12")
            #expect(problem.solvePart2() == 12 * 12)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 507_214)
            #expect(problem.solvePart2() == 72_553_319)
        }
    }
}
