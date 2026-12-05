@testable import AoC_2021
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2021_Day24

private struct Day24 {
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

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 99_911_993_949_684)
        #expect(problem.solvePart2() == 62_911_941_716_111)
    }
}
