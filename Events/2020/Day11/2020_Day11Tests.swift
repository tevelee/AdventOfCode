import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day11

extension Year2020 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day11 {
        private let example: Input = """
        L.LL.LL.LL
        LLLLLLL.LL
        L.L.L..L..
        LLLL.LL.LL
        L.LL.LL.LL
        L.LLLLL.LL
        ..L.L.....
        LLLLLLLLLL
        L.LLLLLL.L
        L.LLLLL.LL
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 37)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 26)
        }

        @Test
        func seesAllEightDirections() throws {
            let problem = try CurrentPuzzle("""
            .......#.
            ...#.....
            .#.......
            .........
            ..#L....#
            ....#....
            .........
            #........
            ...#.....
            """)
            #expect(problem.occupiedSeatsVisible(x: 3, y: 4) == 8)
        }

        @Test
        func emptySeatBlocksView() throws {
            let problem = try CurrentPuzzle("""
            .............
            .L.L.#.#.#.#.
            .............
            """)
            #expect(problem.occupiedSeatsVisible(x: 1, y: 1) == 0)
        }

        @Test
        func occupiedSeatsBetweenSightLines() throws {
            let problem = try CurrentPuzzle("""
            .##.##.
            #.#.#.#
            ##...##
            ...L...
            ##...##
            #.#.#.#
            .##.##.
            """)
            #expect(problem.occupiedSeatsVisible(x: 3, y: 3) == 0)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 2412)
            #expect(problem.solvePart2() == 2176)
        }
    }
}
