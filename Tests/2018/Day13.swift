import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day13
extension CurrentPuzzle: Puzzle {}

private struct Day13 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(#"""
        /->-\
        |   |  /----\
        | /-+--+-\  |
        | | |  | v  |
        \-+-/  \-+--/
          \------/
        """#)
        #expect(problem.solvePart1() == "7,3")
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(#"""
        />-<\
        |   |
        | /<+-\
        | | | v
        \>+</ |
          |   ^
          \<->/
        """#)
        #expect(problem.solvePart2() == "6,4")
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == "94,78")
        #expect(problem.solvePart2() == "26,85")
    }
}
