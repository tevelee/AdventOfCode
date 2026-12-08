import AoC_2026
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2026_Day7

extension Year2026 {
    struct Day7 {
        private let example: Input = """
        A is at 10606,13707
        B is +17,-161 from A
        C is -91,+60 from D
        E is at 10379,13888
        G is +0,-0 from H
        SHOVEL is between F and C
        F is at 9960,13817
        D is between E and B
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            try #expect(problem.solvePart1() == "10185,13797")
        }

        @Test(arguments: [false, true])
        func relativeAndMidpointTogether(reverse: Bool) throws {
            let lines = [
                "A is +3,-4 from X",
                "A is between X and B",
                "B is at 10,20",
                "SHOVEL is +0,+0 from A",
            ]
            let problem = try CurrentPuzzle(.text((reverse ? lines.reversed() : lines).joined(separator: "\n")))
            try #expect(problem.solvePart2() == "4,28")
            try #expect(problem.solvePart1() == "7,24")
            try #expect(problem.solvePart2() == "4,28")
        }

        @Test
        func unanchoredLocations() throws {
            let problem = try CurrentPuzzle("""
            A is +3,-4 from X
            A is between X and SHOVEL
            """)
            #expect(throws: SolutionError("Cannot uniquely locate X")) { try problem.solvePart2() }
        }

        @Test
        func sharedUnknownCancels() throws {
            let problem = try CurrentPuzzle("""
            A is between SHOVEL and X
            A is between B and X
            B is at -3,8
            """)
            try #expect(problem.solvePart1() == "-3,8")
            #expect(throws: SolutionError("Cannot uniquely locate X")) { try problem.solvePart2() }
        }

        @Test
        func conflictingInstructions() throws {
            let problem = try CurrentPuzzle("""
            SHOVEL is at 1,2
            B is at 0,0
            X is at 0,0
            X is +1,+0 from B
            """)
            try #expect(problem.solvePart1() == "1,2")
            #expect(throws: SolutionError("Conflicting instructions for X")) { try problem.solvePart2() }
        }

        @Test
        func fractionalMidpoint() throws {
            let problem = try CurrentPuzzle("""
            A is at 0,0
            B is at 1,2
            X is between A and B
            """)
            #expect(throws: SolutionError("Nonintegral coordinates for X")) { try problem.solvePart2() }
        }

        @Test
        func malformedInstruction() {
            #expect(throws: ParseError.self) { try CurrentPuzzle("X is between A") }
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            try #expect(problem.solvePart1() == "10475,11012")
            try #expect(problem.solvePart2() == "14327,13754")
        }
    }
}
