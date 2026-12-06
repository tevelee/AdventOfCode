import AoC_2021
import Testing

private typealias CurrentPuzzle = AoC_2021_Day24

extension Year2021 {
    struct Day24 {
        @Test
        func negatesInput() throws {
            let program: Input = """
            inp x
            mul x -1
            """
            let problem = try CurrentPuzzle(program)
            #expect(problem.run(inputDigits: [4])["x"] == -4)
        }

        private let tripleComparison: Input = """
        inp z
        inp x
        mul z 3
        eql z x
        """

        @Test
        func secondInputIsTripleTheFirst() throws {
            let problem = try CurrentPuzzle(tripleComparison)
            #expect(problem.run(inputDigits: [2, 6])["z"] == 1)
        }

        @Test
        func secondInputDiffersFromTripleTheFirst() throws {
            let problem = try CurrentPuzzle(tripleComparison)
            #expect(problem.run(inputDigits: [2, 7])["z"] == 0)
        }

        @Test
        func distributesBinaryDigitsAcrossRegisters() throws {
            let program: Input = """
            inp w
            add z w
            mod z 2
            div w 2
            add y w
            mod y 2
            div w 2
            add x w
            mod x 2
            div w 2
            mod w 2
            """
            let problem = try CurrentPuzzle(program)
            #expect(problem.run(inputDigits: [10]) == ["w": 1, "x": 0, "y": 1, "z": 0])
        }

        @Test
        func untouchedRegisterEqualsZero() throws {
            let program: Input = "eql x 0"
            let problem = try CurrentPuzzle(program)
            #expect(problem.run(inputDigits: [])["x"] == 1)
        }

        @Test
        func pairedDigitsMustBothStayBetweenOneAndNine() throws {
            // The first block pushes w + 2. The second requires its input to equal that value minus 5.
            let program: Input = """
            inp w
            div z 1
            add y w
            add y 2
            add z y
            inp w
            add x z
            div z 26
            add x -5
            eql x w
            eql x 0
            add z x
            """
            let problem = try CurrentPuzzle(program)
            #expect(problem.solvePart1() == 96)
            #expect(problem.solvePart2() == 41)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 99_911_993_949_684)
            #expect(problem.solvePart2() == 62_911_941_716_111)
        }
    }
}
