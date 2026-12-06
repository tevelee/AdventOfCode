import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day25

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day25 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("""
            0,0,0,0
            3,0,0,0
            0,3,0,0
            0,0,3,0
            0,0,0,3
            0,0,0,6
            9,0,0,0
            12,0,0,0
            """)
            #expect(problem.solvePart1() == 2)
        }

        @Test
        func bridgingPoint() throws {
            let problem = try CurrentPuzzle("""
            0,0,0,0
            3,0,0,0
            0,3,0,0
            0,0,3,0
            0,0,0,3
            0,0,0,6
            9,0,0,0
            12,0,0,0
            6,0,0,0
            """)
            #expect(problem.solvePart1() == 1)
        }

        @Test
        func fourConstellations() throws {
            let problem = try CurrentPuzzle("""
            -1,2,2,0
            0,0,2,-2
            0,0,0,-2
            -1,2,0,0
            -2,-2,-2,2
            3,0,2,-1
            -1,3,2,2
            -1,0,-1,0
            0,2,1,-2
            3,0,0,0
            """)
            #expect(problem.solvePart1() == 4)
        }

        @Test
        func threeConstellations() throws {
            let problem = try CurrentPuzzle("""
            1,-1,0,1
            2,0,-1,0
            3,2,-1,0
            0,0,3,1
            0,0,-1,-1
            2,3,-2,0
            -2,2,0,0
            2,-2,0,-1
            1,-1,0,-1
            3,2,0,2
            """)
            #expect(problem.solvePart1() == 3)
        }

        @Test
        func eightConstellations() throws {
            let problem = try CurrentPuzzle("""
            1,-1,-1,-2
            -2,-2,0,1
            0,2,1,3
            -2,3,-2,1
            0,2,3,-2
            -1,-1,1,-2
            0,-2,-1,0
            -2,2,3,-1
            1,2,2,0
            -1,-2,0,-2
            """)
            #expect(problem.solvePart1() == 8)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 310)
        }
    }
}
