import AoC_2018
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2018_Day7

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day7 {
        private let example: Input = """
        Step C must be finished before step A can begin.
        Step C must be finished before step F can begin.
        Step A must be finished before step B can begin.
        Step A must be finished before step D can begin.
        Step B must be finished before step E can begin.
        Step D must be finished before step E can begin.
        Step F must be finished before step E can begin.
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == "CABDFE")
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2(workers: 2, baseDuration: 0) == 15)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == "EPWCFXKISTZVJHDGNABLQYMORU")
            #expect(problem.solvePart2(workers: 5, baseDuration: 60) == 952)
        }
    }
}
