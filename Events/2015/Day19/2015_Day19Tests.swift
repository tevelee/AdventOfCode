import AoC_2015
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2015_Day19

extension Year2015 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day19 {
        private let example: Input = """
        e => H
        e => O
        H => HO
        H => OH
        O => HH

        HOH
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 4)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 3)
        }

        @Test
        func part1_longerMolecule() throws {
            let problem = try CurrentPuzzle("H => HO\nH => OH\nO => HH\n\nHOHOHO")
            #expect(problem.solvePart1() == 7)
        }

        @Test
        func replacementBesideDigit() throws {
            let problem = try CurrentPuzzle("H => OO\n\nH2O")
            #expect(problem.replacements() == ["OO2O"])
        }

        @Test
        func part2_longerMolecule() throws {
            let problem = try CurrentPuzzle("e => H\ne => O\nH => HO\nH => OH\nO => HH\n\nHOHOHO")
            #expect(problem.solvePart2() == 6)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 509)
            #expect(problem.solvePart2() == 195)
        }
    }
}
