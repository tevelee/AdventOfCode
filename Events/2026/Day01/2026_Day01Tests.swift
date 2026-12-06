import AoC_2026
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2026_Day1

extension Year2026 {
    struct Day1 {
        private let example: Input = """
        57
        57
        55
        57
        76
        78
        57
        45
        43
        78
        43
        76
        43
        78
        57
        45
        57
        76
        43
        43
        76
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 186_276)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 193_050)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 36_376_469)
            #expect(problem.solvePart2() == 284_762_202)
        }
    }
}
