import AoC_2024
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2024_Day11

extension Year2024 {
    struct Day11 {
        private let example: Input = "125 17"

        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle("0 1 10 99 999")
            #expect(problem.solve(times: 1) == 7)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solve(times: 6) == 22)
        }

        @Test
        func part1_intro3() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solve(times: 25) == 55312)
        }

        @Test
        func releasesPuzzleAfterSolving() throws {
            weak var solved: CurrentPuzzle?
            do {
                let problem = try CurrentPuzzle("11 11")
                #expect(problem.solve(times: 1) == 4)
                solved = problem
            }
            #expect(solved == nil)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solve(times: 25) == 217_812)
            #expect(problem.solve(times: 75) == 259_112_729_857_522)
        }
    }
}
