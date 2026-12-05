import AoC_2018
import PuzzleTestSupport
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2018_Day21

private struct Day21 {
    private let twoHaltingValues: Input = """
    #ip 5
    seti 1 0 1
    eqrr 1 0 2
    addr 2 5 5
    seti 4 0 5
    seti 99 0 5
    seti 2 0 1
    eqrr 1 0 2
    addr 2 5 5
    seti 0 0 5
    seti 99 0 5
    """

    @Test
    func firstHaltingValue() throws {
        let problem = try CurrentPuzzle(twoHaltingValues)
        #expect(problem.solvePart1() == 1)
    }

    @Test
    func lastHaltingValue() throws {
        let problem = try CurrentPuzzle(twoHaltingValues)
        #expect(problem.solvePart2() == 2)
    }

    // The four counter states offer 1,1,2,2 or 1,2,1,1 before repeating.
    @Test(arguments: ["gtri 2 1 1", "eqri 2 1 1"])
    func differentStatesCanOfferTheSameHaltingValue(comparison: String) throws {
        let problem = try CurrentPuzzle(.text("""
        #ip 5
        seti 3 0 2
        addi 2 1 2
        bani 2 3 2
        \(comparison)
        addi 1 1 1
        eqrr 0 1 3
        addr 3 5 5
        seti 0 0 5
        seti 99 0 5
        """))
        #expect(problem.solvePart2() == 2)
    }

    @Test
    func comparisonCanReadTheBoundInstructionPointer() throws {
        let problem = try CurrentPuzzle("""
        #ip 5
        seti 0 0 5
        eqrr 0 5 1
        addr 1 5 5
        seti 0 0 5
        seti 99 0 5
        """)
        #expect(problem.solvePart1() == 1)
        #expect(problem.solvePart2() == 1)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 2_525_738)
        #expect(problem.solvePart2() == 11_316_540)
    }
}
