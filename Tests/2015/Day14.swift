import AoC_2015
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2015_Day14
extension CurrentPuzzle: Puzzle {}

private struct Day14 {
    private let example: Input = """
    Comet can fly 14 km/s for 10 seconds, but then must rest for 127 seconds.
    Dancer can fly 16 km/s for 11 seconds, but then must rest for 162 seconds.
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1(seconds: 1000) == 1120)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2(seconds: 1000) == 689)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 2696)
        #expect(problem.solvePart2() == 1084)
    }
}
