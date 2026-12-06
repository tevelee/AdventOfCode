import AoC_2026
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2026_Day5

extension Year2026 {
    struct Day5 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("[9] [*9] [/2] [1->9] [oct] [bksp]")
            #expect(problem.solvePart1() == 4268)
        }

        @Test
        func part1_includesShorterSequences() throws {
            let problem = try CurrentPuzzle("[12]")
            #expect(problem.solvePart1() == 12 + 1212 + 121212)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("[9] [*9] [/2] [1->9] [oct] [bksp]")
            #expect(problem.solvePart2() == 35_332_647)
        }

        @Test
        func part2_ignoresPressesThatExceedFourDigits() throws {
            let problem = try CurrentPuzzle("[9999] [10000] [bksp]")
            #expect(problem.solvePart2() == 9 + 99 + 999 + 9999)
        }

        @Test
        func part2_ignoresProductsTooLargeForAnInt() throws {
            let problem = try CurrentPuzzle("[9999] [*999999999999999999]")
            #expect(problem.solvePart2() == 9999)
        }

        @Test
        func appendPreservesLeadingZeros() throws {
            let problem = try CurrentPuzzle("[01]")
            #expect(problem.solvePart1() == 1 + 101 + 10101)
        }

        @Test
        func replacementPreservesLeadingZerosOnBothSides() throws {
            let problem = try CurrentPuzzle("[01] [01->02]")
            #expect(problem.solvePart1() == 1 + 101 + 10101 + 102)
        }

        @Test(arguments: ["[/00]", "[*\(UInt.max)]", "[1->]", "[1]extra"])
        func rejectsInvalidButtonLabels(_ label: String) {
            #expect(throws: ParseError.self) { try CurrentPuzzle(.text(label)) }
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 26_341)
            #expect(problem.solvePart2() == 40_190_719)
        }
    }
}
