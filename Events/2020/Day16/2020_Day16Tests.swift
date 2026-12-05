import AoC_2020
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2020_Day16

@Suite(.disabled("Puzzle solution pending"))
private struct Day16 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("""
        class: 1-3 or 5-7
        row: 6-11 or 33-44
        seat: 13-40 or 45-50

        your ticket:
        7,1,14

        nearby tickets:
        7,3,47
        40,4,50
        55,2,20
        38,6,12
        """)
        #expect(problem.solvePart1() == 71)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle("""
        class: 0-1 or 4-19
        row: 0-5 or 8-19
        seat: 0-13 or 16-19

        your ticket:
        11,12,13

        nearby tickets:
        3,9,18
        15,1,5
        5,14,9
        """)
        #expect(problem.solvePart2(fieldPrefix: "row") == 11)
        #expect(problem.solvePart2(fieldPrefix: "class") == 12)
        #expect(problem.solvePart2(fieldPrefix: "seat") == 13)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 20_013)
        #expect(problem.solvePart2(fieldPrefix: "departure") == 5_977_293_343_129)
    }
}
