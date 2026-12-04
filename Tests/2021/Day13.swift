import AoC_2021
import Testing

private typealias CurrentPuzzle = AoC_2021_Day13
extension CurrentPuzzle: Puzzle {}

private struct Day13 {
    private let example: Input = """
    6,10
    0,14
    9,10
    0,3
    10,4
    4,11
    6,0
    6,12
    4,1
    0,13
    10,12
    3,4
    3,0
    8,4
    1,10
    2,14
    8,10
    9,0

    fold along y=7
    fold along x=5
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 17)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 729)
        #expect(problem.solvePart2() == "RGZLBHFP")
    }
}
