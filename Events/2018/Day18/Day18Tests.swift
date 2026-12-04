import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day18
extension CurrentPuzzle: Puzzle {}

@Suite(.disabled("Puzzle solution pending"))
private struct Day18 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("""
        .#.#...|#.
        .....#|##|
        .|..|...#.
        ..|#.....#
        #.#|||#|#|
        ...#.||...
        .|....|...
        ||...#|.#|
        |.||||..|.
        ...#.|..|.
        """)
        #expect(problem.solvePart1() == 1147)
    }

    @Test
    func stableLandscape() throws {
        let problem = try CurrentPuzzle("""
        ||
        ##
        """)
        #expect(problem.solvePart2() == 4)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 637_550)
        #expect(problem.solvePart2() == 201_465)
    }
}
