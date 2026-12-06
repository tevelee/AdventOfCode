import AoC_2024
import Testing

private typealias CurrentPuzzle = AoC_2024_Day14

extension Year2024 {
    struct Day14 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("""
            p=0,4 v=3,-3
            p=6,3 v=-1,-3
            p=10,3 v=-1,2
            p=2,0 v=2,-1
            p=0,0 v=1,3
            p=3,0 v=-2,-2
            p=7,6 v=-1,-3
            p=3,0 v=-1,-2
            p=9,3 v=2,3
            p=7,3 v=-1,2
            p=2,4 v=2,-3
            p=9,5 v=-3,-3
            """)
            #expect(problem.solvePart1(width: 11, height: 7) == 12)
        }

        @Test
        func part1_emptyQuadrantsHaveZeroSafetyFactor() throws {
            let problem = try CurrentPuzzle("p=0,0 v=0,0")
            #expect(problem.solvePart1(width: 11, height: 7) == 0)
        }

        @Test
        func part2_fieldWithoutTreeFrame() throws {
            let problem = try CurrentPuzzle("p=0,0 v=1,1")
            #expect(problem.solvePart2(width: 41, height: 43) == 0)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(width: 101, height: 103) == 228_690_000)
            #expect(problem.solvePart2(width: 101, height: 103) == 7_093)
        }
    }
}
