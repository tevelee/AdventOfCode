import AoC_2024
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2024_Day18
extension CurrentPuzzle: Puzzle {
    convenience init(_ input: Input) throws {
        try self.init(input, range: 0...70)
    }
}

private struct Day18 {
    private let example: Input = """
    5,4
    4,2
    4,5
    3,0
    2,1
    6,3
    2,4
    1,5
    0,6
    3,3
    2,6
    5,1
    1,2
    5,5
    2,5
    6,5
    1,4
    0,4
    6,4
    1,1
    6,1
    1,0
    0,5
    1,6
    2,0
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example, range: 0...6)
        #expect(problem.solvePart1(limit: 12) == 22)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example, range: 0...6)
        #expect(problem.solvePart2() == "6,1")
    }

    @Test
    func bytesCanLeaveAnOpenRoute() throws {
        let problem = try CurrentPuzzle("1,0", range: 0...1)
        #expect(problem.solvePart2() == nil)
    }

    @Test
    func corruptingTheEntranceCutsOffTheExit() throws {
        let problem = try CurrentPuzzle("""
        5,4
        4,4
        """, range: 4...5)
        #expect(problem.solvePart1(limit: 2) == 0)
        #expect(problem.solvePart2() == "4,4")
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1(limit: 1024) == 306)
        #expect(problem.solvePart2() == "38,63")
    }
}
