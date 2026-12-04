@testable import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day5
extension CurrentPuzzle: Puzzle {}

@Suite(.disabled("Puzzle solution pending"))
private struct Day5 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("3,0,4,0,99")
        #expect(problem.solvePart1() == 1)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle("3,9,7,9,10,9,4,9,99,-1,8")
        #expect(problem.solvePart2(input: 5) == 1)
    }

    @Test
    func mixedParameterModes() throws {
        let problem = try CurrentPuzzle("1002,4,3,4,33")
        #expect(problem.memoryAfterExecution() == [1002, 4, 3, 4, 99])
    }

    @Test
    func negativeImmediate() throws {
        let problem = try CurrentPuzzle("1101,100,-1,4,0")
        #expect(problem.memoryAfterExecution() == [1101, 100, -1, 4, 99])
    }

    @Test
    func positionEqualsEight() throws {
        let problem = try CurrentPuzzle("3,9,8,9,10,9,4,9,99,-1,8")
        #expect(problem.solvePart2(input: 8) == 1)
        #expect(problem.solvePart2(input: 9) == 0)
    }

    @Test
    func immediateEqualsEight() throws {
        let problem = try CurrentPuzzle("3,3,1108,-1,8,3,4,3,99")
        #expect(problem.solvePart2(input: 8) == 1)
        #expect(problem.solvePart2(input: 7) == 0)
    }

    @Test
    func immediateLessThanEight() throws {
        let problem = try CurrentPuzzle("3,3,1107,-1,8,3,4,3,99")
        #expect(problem.solvePart2(input: 7) == 1)
        #expect(problem.solvePart2(input: 8) == 0)
    }

    @Test
    func positionJump() throws {
        let problem = try CurrentPuzzle("3,12,6,12,15,1,13,14,13,4,13,99,-1,0,1,9")
        #expect(problem.solvePart2(input: 0) == 0)
        #expect(problem.solvePart2(input: -1) == 1)
    }

    @Test
    func immediateJump() throws {
        let problem = try CurrentPuzzle("3,3,1105,-1,9,1101,0,0,12,4,12,99,1")
        #expect(problem.solvePart2(input: 0) == 0)
        #expect(problem.solvePart2(input: 1) == 1)
    }

    @Test
    func threeWayComparison() throws {
        let problem = try CurrentPuzzle("3,21,1008,21,8,20,1005,20,22,107,8,21,20,1006,20,31,1106,0,36,98,0,0,1002,21,125,20,4,20,1105,1,46,104,999,1105,1,46,1101,1000,1,20,4,20,1105,1,46,98,99")
        #expect(problem.solvePart2(input: 7) == 999)
        #expect(problem.solvePart2(input: 8) == 1000)
        #expect(problem.solvePart2(input: 9) == 1001)
    }

    @Test
    func inputAndOutputAtAddressFifty() throws {
        let problem = try CurrentPuzzle("3,50,4,50,99,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0")
        #expect(problem.solvePart1() == 1)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 12_440_243)
        #expect(problem.solvePart2(input: 5) == 15_486_302)
    }
}
