import AoC_2026
import Testing

private typealias CurrentPuzzle = AoC_2026_Day2

extension Year2026 {
    struct Day2 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle("obbvb")
            #expect(problem.solvePart1() == 16)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle("roygbv")
            #expect(problem.solvePart1() == 11)
        }

        @Test
        func part1_intro3() throws {
            let problem = try CurrentPuzzle("vbgyor")
            #expect(problem.solvePart1() == 30)
        }

        @Test
        func part1_intro4() throws {
            let problem = try CurrentPuzzle("vvvvvv")
            #expect(problem.solvePart1() == 35)
        }

        @Test
        func part2_intro1() throws {
            let problem = try CurrentPuzzle("rybryb")
            #expect(problem.solvePart2() == 32)
        }

        @Test
        func part2_intro2() throws {
            let problem = try CurrentPuzzle("vrvbvg")
            #expect(problem.solvePart2() == 33)
        }

        @Test
        func part2_intro3() throws {
            let problem = try CurrentPuzzle("groovyyoyo")
            #expect(problem.solvePart2() == 55)
        }

        @Test
        func part2_intro4() throws {
            let problem = try CurrentPuzzle("roygbvroygbvroygbv")
            #expect(problem.solvePart2() == 103)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 3362)
            #expect(problem.solvePart2() == 5509)
        }
    }
}
