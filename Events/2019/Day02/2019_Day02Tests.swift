import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day2

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day2 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle("1,0,0,0,99")
            #expect(problem.solvePart1(noun: 0, verb: 0) == 2)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle("1,9,10,3,2,3,11,0,99,30,40,50")
            #expect(problem.solvePart1(noun: 9, verb: 10) == 3500)
        }

        @Test
        func multiplyAndStore() throws {
            let problem = try CurrentPuzzle("2,3,0,3,99")
            #expect(problem.memoryAfterExecution() == [2, 3, 0, 6, 99])
        }

        @Test
        func multiplyOutsideProgram() throws {
            let problem = try CurrentPuzzle("2,4,4,5,99,0")
            #expect(problem.memoryAfterExecution() == [2, 4, 4, 5, 99, 9801])
        }

        @Test
        func overwritesUpcomingOpcode() throws {
            let problem = try CurrentPuzzle("1,1,1,4,99,5,6,0,99")
            #expect(problem.memoryAfterExecution() == [30, 1, 1, 4, 2, 5, 6, 0, 99])
        }

        @Test
        func twelveOhTwoProgramAlarm() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart2(target: 2_782_414) == 1202)
        }

        @Test
        func addsFirstCellToItself() throws {
            let problem = try CurrentPuzzle("1,0,0,3,99")
            #expect(problem.memoryAfterExecution() == [1, 0, 0, 2, 99])
        }

        @Test
        func positionalAdd() throws {
            let problem = try CurrentPuzzle("""
            1,10,20,30,99,0,0,0,0,0,12,0,0,0,0,0,0,0,0,0,34,0,0,0,0,0,0,0,0,0,0
            """)
            #expect(problem.memoryAfterExecution().dropFirst(30).first == 46)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(noun: 12, verb: 2) == 2_782_414)
            #expect(problem.solvePart2(target: 19_690_720) == 9820)
        }
    }
}
