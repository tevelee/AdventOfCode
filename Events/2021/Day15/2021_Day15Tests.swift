import AoC_2021
import Testing

private typealias CurrentPuzzle = AoC_2021_Day15

extension Year2021 {
    struct Day15 {
        private let example: Input = """
        1163751742
        1381373672
        2136511328
        3694931569
        7463417111
        1319128137
        1359912421
        3125421639
        1293138521
        2311944581
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 40)
        }

        @Test
        func part1_rectangularCave() throws {
            let cave: Input = """
            191
            111
            """
            let problem = try CurrentPuzzle(cave)
            #expect(problem.solvePart1() == 3)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 315)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 415)
            #expect(problem.solvePart2() == 2864)
        }
    }
}
