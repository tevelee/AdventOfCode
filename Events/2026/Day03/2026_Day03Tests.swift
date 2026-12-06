import AoC_2026
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2026_Day3

extension Year2026 {
    struct Day3 {
        private let firstExample: Input = """
        #...#
        .....
        .....
        .....
        #...#
        """

        private let fourthExample: Input = """
        #.###
        .##.#
        ##.##
        .#.#.
        .##.#
        """

        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle(firstExample)
            #expect(problem.solvePart1() == 1)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle("""
            .#..#
            .....
            .....
            .#..#
            .....
            """)
            #expect(problem.solvePart1() == 1)
        }

        @Test
        func part1_intro3() throws {
            let problem = try CurrentPuzzle("""
            .....
            .....
            .##..
            .##..
            .....
            """)
            #expect(problem.solvePart1() == 1)
        }

        @Test
        func part1_intro4() throws {
            let problem = try CurrentPuzzle(fourthExample)
            #expect(problem.solvePart1() == 1)
        }

        @Test
        func part1_intro5() throws {
            let problem = try CurrentPuzzle("""
            #..#
            .##.
            .##.
            #..#
            """)
            #expect(problem.solvePart1() == 2)
        }

        @Test
        func part1_intro6() throws {
            let problem = try CurrentPuzzle("""
            #...#
            .....
            ..#.#
            .....
            #.#.#
            """)
            #expect(problem.solvePart1() == 2)
        }

        @Test
        func part1_intro7() throws {
            let problem = try CurrentPuzzle("""
            #...#..
            .......
            ..#...#
            .......
            #...#..
            .......
            ..#...#
            """)
            #expect(problem.solvePart1() == 2)
        }

        @Test
        func part1_intro8() throws {
            let problem = try CurrentPuzzle("""
            .##..
            .##.#
            .....
            #.##.
            ..##.
            """)
            #expect(problem.solvePart1() == 2)
        }

        @Test
        func part1_intro9() throws {
            let problem = try CurrentPuzzle("""
            #.#.#
            .....
            #.#.#
            .....
            #.#.#
            """)
            #expect(problem.solvePart1() == 5)
        }

        @Test
        func part1_intro10() throws {
            let problem = try CurrentPuzzle("""
            #####
            #####
            #####
            #####
            #####
            """)
            #expect(problem.solvePart1() == 30)
        }

        @Test
        func part2_intro1() throws {
            let problem = try CurrentPuzzle(firstExample)
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func part2_intro2() throws {
            let problem = try CurrentPuzzle("""
            .#...
            ....#
            .....
            #....
            ...#.
            """)
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func part2_intro3() throws {
            let problem = try CurrentPuzzle("""
            ..#..
            .....
            #...#
            .....
            ..#..
            """)
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func part2_intro4() throws {
            let problem = try CurrentPuzzle("""
            ....#..
            .......
            #......
            .......
            ......#
            .......
            ..#....
            """)
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func part2_intro5() throws {
            let problem = try CurrentPuzzle("""
            #..#..#
            .......
            .......
            #..#..#
            .......
            .......
            #..#..#
            """)
            #expect(problem.solvePart2() == 6)
        }

        @Test
        func part2_intro6() throws {
            let problem = try CurrentPuzzle("""
            ..#....
            ....#..
            .#....#
            ...#...
            #....#.
            ..#....
            ....#..
            """)
            #expect(problem.solvePart2() == 6)
        }

        @Test
        func part2_intro7() throws {
            let problem = try CurrentPuzzle(fourthExample)
            #expect(problem.solvePart2() == 5)
        }

        @Test
        func part2_intro8() throws {
            let problem = try CurrentPuzzle("""
            #######
            #######
            #######
            #######
            #######
            #######
            #######
            """)
            #expect(problem.solvePart2() == 196)
        }

        @Test
        func part1_singleMarkedCorner() throws {
            let problem = try CurrentPuzzle("#")
            #expect(problem.solvePart1() == 0)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 413)
            #expect(problem.solvePart2() == 2467)
        }
    }
}
