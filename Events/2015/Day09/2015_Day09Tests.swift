@testable import AoC_2015
import PuzzleTestSupport
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2015_Day9

@Suite(.disabled("Puzzle solution pending"))
private struct Day9 {
    private let example: Input = """
    London to Dublin = 464
    London to Belfast = 518
    Dublin to Belfast = 141
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 605)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 982)
    }

    @Test
    func allSixRoutes() throws {
        let problem = try CurrentPuzzle(example)
        let routes = [
            ["Dublin", "London", "Belfast"], ["London", "Dublin", "Belfast"], ["London", "Belfast", "Dublin"],
            ["Dublin", "Belfast", "London"], ["Belfast", "Dublin", "London"], ["Belfast", "London", "Dublin"]
        ]
        #expect(routes.map { problem.distance(along: $0) } == [982, 605, 659, 659, 605, 982])
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 141)
        #expect(problem.solvePart2() == 736)
    }
}
