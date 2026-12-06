import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day7

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day7 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("3,15,3,16,1002,16,10,16,1,16,15,15,4,15,99,0,0")
            #expect(problem.solvePart1() == 43_210)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("3,26,1001,26,-4,26,3,27,1002,27,2,27,1,27,26,27,4,27,1001,28,-1,28,1005,28,6,99,0,0,5")
            #expect(problem.solvePart2() == 139_629_729)
        }

        @Test
        func ascendingPhaseSettings() throws {
            let problem = try CurrentPuzzle("3,23,3,24,1002,24,10,24,1002,23,-1,23,101,5,23,23,1,24,23,23,4,23,99,0,0")
            #expect(problem.solvePart1() == 54_321)
        }

        @Test
        func mixedPhaseSettings() throws {
            let problem = try CurrentPuzzle("3,31,3,32,1002,32,10,32,1001,31,-2,31,1007,31,0,33,1002,33,7,33,1,33,31,31,1,32,31,31,4,31,99,0,0,0")
            #expect(problem.solvePart1() == 65_210)
        }

        @Test
        func secondFeedbackLoop() throws {
            let problem = try CurrentPuzzle("3,52,1001,52,-5,52,3,53,1,52,56,54,1007,54,5,55,1005,55,26,1001,54,-5,54,1105,1,12,1,53,54,53,1008,54,0,55,1001,55,1,55,2,53,55,53,4,53,1001,56,-1,56,1005,56,6,99,0,0,0,0,10")
            #expect(problem.solvePart2() == 18_216)
        }

        @Test
        func signalPassesThroughFivePhases() throws {
            let problem = try CurrentPuzzle("3,15,3,16,1002,16,10,16,1,16,15,15,4,15,99,0,0")
            #expect(problem.signal(phases: [3, 1, 2, 4, 0]) == 31_240)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 118_936)
            #expect(problem.solvePart2() == 57_660_948)
        }
    }
}
