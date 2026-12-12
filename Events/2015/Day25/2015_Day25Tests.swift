import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day25

extension Year2015 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day25 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("To continue, please consult the code grid in the manual.  Enter the code at row 6, column 6.")
            #expect(problem.solvePart1() == 27_995_004)
        }

        @Test
        func twelfthCode() throws {
            let problem = try CurrentPuzzle("To continue, please consult the code grid in the manual.  Enter the code at row 4, column 2.")
            #expect(problem.solvePart1() == 32_451_966)
        }

        @Test
        func fifteenthCode() throws {
            let problem = try CurrentPuzzle("To continue, please consult the code grid in the manual.  Enter the code at row 1, column 5.")
            #expect(problem.solvePart1() == 10_071_777)
        }

        @Test
        func survivingPageOfTheManual() throws {
            let problem = try CurrentPuzzle("To continue, please consult the code grid in the manual.  Enter the code at row 1, column 1.")
            let page = (1...6).map { row in (1...6).map { problem.code(row: row, column: $0) } }
            #expect(page == [
                [20151125, 18749137, 17289845, 30943339, 10071777, 33511524],
                [31916031, 21629792, 16929656, 7726640, 15514188, 4041754],
                [16080970, 8057251, 1601130, 7981243, 11661866, 16474243],
                [24592653, 32451966, 21345942, 9380097, 10600672, 31527494],
                [77061, 17552253, 28094349, 6899651, 9250759, 31663883],
                [33071741, 6796745, 25397450, 24659492, 1534922, 27995004],
            ])
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 19_980_801)
        }
    }
}
