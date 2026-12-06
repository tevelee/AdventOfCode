import AoC_2022
import Testing

private typealias CurrentPuzzle = AoC_2022_Day1

extension Year2022 {
    struct Day1 {
        private let example: Input = """
        1000
        2000
        3000

        4000

        5000
        6000

        7000
        8000
        9000

        10000
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 24_000)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 45_000)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 68_802)
            #expect(problem.solvePart2() == 205_370)
        }
    }
}
