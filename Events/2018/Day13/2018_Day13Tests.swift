import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day13

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day13 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(#"""
            /->-\       \#u{20}
            |   |  /----\
            | /-+--+-\  |
            | | |  | v  |
            \-+-/  \-+--/
              \------/  \#u{20}
            """#)
            #expect(problem.solvePart1() == "7,3")
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(#"""
            />-<\ \#u{20}
            |   | \#u{20}
            | /<+-\
            | | | v
            \>+</ |
              |   ^
              \<->/
            """#)
            #expect(problem.solvePart2() == "6,4")
        }

        @Test
        func headOnCollision() throws {
            let problem = try CurrentPuzzle("|\nv\n|\n|\n|\n^\n|")
            #expect(problem.solvePart1() == "0,3")
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == "94,78")
            #expect(problem.solvePart2() == "26,85")
        }
    }
}
