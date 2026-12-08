import AoC_2026
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2026_Day8

extension Year2026 {
    struct Day8 {
        private let example: Input = """
        Seed: abcde
        Password start: 60
        Password length: 8
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == "dceacbed")
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == "edebcaac")
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == "sjgdckfjgdpsdcsj")
            #expect(problem.solvePart2() == "psgcdpskfjjscdps")
        }
    }
}
