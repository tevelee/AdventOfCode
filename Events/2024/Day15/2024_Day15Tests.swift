import AoC_2024
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2024_Day15

extension Year2024 {
    struct Day15 {
        private let largeExample: Input = """
        ##########
        #..O..O.O#
        #......O.#
        #.OO..O.O#
        #..O@..O.#
        #O#..O...#
        #O..O..O.#
        #.OO.O.OO#
        #....O...#
        ##########

        <vv>^<v^>v>^vv^v>v<>v^v<v<^vv<<<^><<><>>v<vvv<>^v^>^<<<><<v<<<v^vv^v>^
        vvv<<^>^v^^><<>>><>^<<><^vv^^<>vvv<>><^^v>^>vv<>v<<<<v<^v>^<^^>>>^<v<v
        ><>vv>v^v^<>><>>>><^^>vv>v<^^^>>v^v^<^^>v^^>v^<^v>v<>>v^v^<v>v^^<^^vv<
        <<v<^>>^^^^>>>v^<>vvv^><v<<<>^^^vv^<vvv>^>v<^^^^v<>^>vvvv><>>v^<<^^^^^
        ^><^><>>><>^^<<^^v>>><^<v>^<vv>>v>>>^v><>^v><<<<v>>v<v<v>vvv>^<><<>^><
        ^>><>^v<><^vvv<^^<><v<<<<<><^v<<<><<<^^<v<^^^><^>>^<v^><<<^>>^v<v^v<v^
        >^>>^v>vv>^<<^v<>><<><<v<<v><>v<^vv<<<>^^v^>^^>>><<^v>>v^v><^^>>^<>vv^
        <><^^>^^^<><vvvvv^v<v<<>^v<v>v<<^><<><<><<<^^<<<^<<>><<><^^^>^^<>^>v<>
        ^^>vv<^v^v<vv>^<><v<^v>^^^>>>^^vvv^>vvv<>>>^<^>>>>>^<<^v>^vvv<>^<><<v>
        v^^>>><<^^<>>^v^<v^vv<>v^<<>^<^v^v><^<<<><<^<v><v<>vv>>v><v^<vv<>v^<<^
        """

        @Test
        func part1_small() throws {
            let problem = try CurrentPuzzle("""
            ########
            #..O.O.#
            ##@.O..#
            #...O..#
            #.#.O..#
            #...O..#
            #......#
            ########

            <^^>>>vv<v>>v<<
            """)
            #expect(problem.solvePart1() == 2_028)
        }

        @Test
        func part1_large() throws {
            let problem = try CurrentPuzzle(largeExample)
            #expect(problem.solvePart1() == 10_092)
        }

        @Test
        func part2_small() throws {
            let problem = try CurrentPuzzle("""
            #######
            #...#.#
            #.....#
            #..OO@#
            #..O..#
            #.....#
            #######

            <vv<<^^<<^^
            """)
            #expect(problem.solvePart2() == 105 + 207 + 306)
        }

        @Test
        func part2_large() throws {
            let problem = try CurrentPuzzle(largeExample)
            #expect(problem.solvePart2() == 9_021)
        }

        @Test
        func oneBlockedBoxStopsTheWholePush() throws {
            let problem = try CurrentPuzzle("""
            ########
            #..#...#
            #..OO..#
            #.@O...#
            #......#
            ########

            >>v>^
            """)
            #expect(problem.solvePart2() == 206 + 208 + 307)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 1_499_739)
            #expect(problem.solvePart2() == 1_522_215)
        }
    }
}
