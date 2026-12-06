import AoC_2024
import Testing

private typealias CurrentPuzzle = AoC_2024_Day21

extension Year2024 {
    struct Day21 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("""
            029A
            980A
            179A
            456A
            379A
            """)
            #expect(problem.solvePart1() == 126_384)
        }

        @Test
        func robotChainForTheFirstDoorCode() throws {
            let problem = try CurrentPuzzle("029A")
            #expect(problem.solve(robots: 0) == 12 * 29)
            #expect(problem.solve(robots: 1) == 28 * 29)
            #expect(problem.solve(robots: 2) == 68 * 29)
        }

        @Test
        func solvingReleasesThePuzzle() throws {
            weak var retained: CurrentPuzzle?
            do {
                let problem = try CurrentPuzzle("029A")
                _ = problem.solvePart2()
                retained = problem
            }
            #expect(retained == nil)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 157_892)
            #expect(problem.solvePart2() == 197_015_606_336_332)
        }
    }
}
