import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day7
extension CurrentPuzzle: Puzzle {}

private struct Day7 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("""
        123 -> x
        456 -> y
        x AND y -> d
        x OR y -> e
        x LSHIFT 2 -> f
        y RSHIFT 2 -> g
        NOT x -> h
        NOT y -> i
        """)
        #expect(problem.solvePart1(wire: "d") == 72)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 3176)
        #expect(problem.solvePart2() == 14_710)
    }
}
