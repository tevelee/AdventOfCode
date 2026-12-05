import AoC_2017
import PuzzleTestSupport
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2017_Day7

@Suite(.disabled("Puzzle solution pending"))
private struct Day7 {
    private let example: Input = """
    pbga (66)
    xhth (57)
    ebii (61)
    havc (66)
    ktlj (57)
    fwft (72) -> ktlj, cntj, xhth
    qoyq (66)
    padx (45) -> pbga, havc, qoyq
    tknk (41) -> ugml, padx, fwft
    jptl (61)
    ugml (68) -> gyxo, ebii, jptl
    gyxo (61)
    cntj (57)
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == "tknk")
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 60)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == "ahnofa")
        #expect(problem.solvePart2() == 802)
    }
}
