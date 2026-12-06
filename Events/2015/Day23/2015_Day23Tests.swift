import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day23

extension Year2015 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day23 {
        @Test
        func exampleUsingResultRegister() throws {
            let problem = try CurrentPuzzle("""
            inc b
            jio b, +2
            tpl b
            inc b
            """)
            #expect(problem.solvePart1(register: "b") == 2)
        }

        @Test
        func publishedRegisterAProgram() throws {
            let problem = try CurrentPuzzle("inc a\njio a, +2\ntpl a\ninc a")
            #expect(problem.solvePart1(register: "a") == 2)
        }

        @Test
        func part2_startsWithOneInA() throws {
            let problem = try CurrentPuzzle("jio a, +2\ninc b\ninc b")
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func jumpToNextInstruction() throws {
            let problem = try CurrentPuzzle("jmp +1")
            #expect(problem.instructionPointer(after: 1) == 1)
        }

        @Test
        func jumpToSelf() throws {
            let problem = try CurrentPuzzle("jmp +0")
            #expect(problem.instructionPointer(after: 3) == 0)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(register: "b") == 184)
            #expect(problem.solvePart2() == 231)
        }
    }
}
