import AoC_2022
import Testing

private typealias CurrentPuzzle = AoC_2022_Day12

extension Year2022 {
    struct Day12 {
        private let example: Input = """
        Sabqponm
        abcryxxl
        accszExk
        acctuvwj
        abdefghi
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 31)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 29)
        }

        @Test
        func cliffCutsOffTheSummit() throws {
            let problem = try CurrentPuzzle("""
            Sa
            E
            """)
            #expect(problem.solvePart1() == nil)
            #expect(problem.solvePart2() == nil)
        }

        @Test
        func startCanBeTheOnlyTrailhead() throws {
            let problem = try CurrentPuzzle("SbcdefghijklmnopqrstuvwxyE")
            #expect(problem.solvePart2() == 25)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 462)
            #expect(problem.solvePart2() == 451)
        }
    }
}
