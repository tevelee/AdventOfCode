@testable import AoC_2018
import PuzzleTestSupport
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2018_Day6

@Suite(.disabled("Puzzle solution pending"))
private struct Day6 {
    private let example: Input = """
    1, 1
    1, 6
    8, 3
    3, 4
    5, 5
    8, 9
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 17)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2(distanceLimit: 32) == 16)
    }

    @Test
    func distanceToAllSixCoordinates() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.totalDistance(x: 4, y: 3) == 30)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 3293)
        #expect(problem.solvePart2(distanceLimit: 10_000) == 45_176)
    }
}
