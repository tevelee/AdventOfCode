import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day9

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day9 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle("1102,34915192,34915192,7,4,7,99,0")
            #expect(problem.solvePart1() == 1_219_070_632_396_864)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle("104,1125899906842624,99")
            #expect(problem.solvePart1() == 1_125_899_906_842_624)
        }

        @Test
        func part2_reportsBoostMode() throws {
            let problem = try CurrentPuzzle("109,10,203,0,204,0,99")
            #expect(problem.solvePart2() == 2)
        }

        @Test
        func quine() throws {
            let problem = try CurrentPuzzle("109,1,204,-1,1001,100,1,100,1008,100,16,101,1006,101,0,99")
            #expect(problem.output() == [109, 1, 204, -1, 1001, 100, 1, 100, 1008, 100, 16, 101, 1006, 101, 0, 99])
        }

        @Test
        func relativeParameterWithNegativeOffset() throws {
            // Set the base to 2000, add 19, and read address 1985 through the relative offset -34.
            let problem = try CurrentPuzzle("1101,42,0,1985,109,2000,109,19,204,-34,99")
            #expect(problem.solvePart1() == 42)
        }

        @Test
        func negativeRelativeParameter() throws {
            let problem = try CurrentPuzzle("1101,67,0,43,109,50,204,-7,99")
            #expect(problem.solvePart1() == 67)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 3_013_554_615)
            #expect(problem.solvePart2() == 50_158)
        }
    }
}
