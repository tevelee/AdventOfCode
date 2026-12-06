import AoC_2022
import Testing

private typealias CurrentPuzzle = AoC_2022_Day17

extension Year2022 {
    struct Day17 {
        private let example: Input = """
        >>><<><>><<<>><>>><<<>>><<<><<<>><>><<>>
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 3068)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 1_514_285_714_288)
        }

        @Test
        func jetsCanLeaveAnOpenShaftToTheFloor() throws {
            let problem = try CurrentPuzzle("<")
            #expect(problem.solvePart2() == 2_200_000_000_000)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 3083)
            #expect(problem.solvePart2() == 1_532_183_908_048)
        }
    }
}
