import AoC_2024
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2024_Day12

extension Year2024 {
    struct Day12 {
        private let smallExample: Input = """
        AAAA
        BBCD
        BBCC
        EEEC
        """

        private let enclosedExample: Input = """
        OOOOO
        OXOXO
        OOOOO
        OXOXO
        OOOOO
        """

        private let largeExample: Input = """
        RRRRIICCFF
        RRRRIICCCF
        VVRRRCCFFF
        VVRCCCJFFF
        VVVVCJJCFE
        VVIVCCJJEE
        VVIIICJJEE
        MIIIIIJJEE
        MIIISIJEEE
        MMMISSJEEE
        """

        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle(smallExample)
            #expect(problem.solvePart1() == 140)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle(enclosedExample)
            #expect(problem.solvePart1() == 772)
        }

        @Test
        func part1_intro3() throws {
            let problem = try CurrentPuzzle(largeExample)
            #expect(problem.solvePart1() == 1_930)
        }

        @Test
        func part2_intro1() throws {
            let problem = try CurrentPuzzle(smallExample)
            #expect(problem.solvePart2() == 80)
        }

        @Test
        func part2_intro2() throws {
            let problem = try CurrentPuzzle(enclosedExample)
            #expect(problem.solvePart2() == 436)
        }

        @Test
        func part2_intro3() throws {
            let problem = try CurrentPuzzle("""
            EEEEE
            EXXXX
            EEEEE
            EXXXX
            EEEEE
            """)
            #expect(problem.solvePart2() == 236)
        }

        @Test
        func part2_intro4() throws {
            let problem = try CurrentPuzzle("""
            AAAAAA
            AAABBA
            AAABBA
            ABBAAA
            ABBAAA
            AAAAAA
            """)
            #expect(problem.solvePart2() == 368)
        }

        @Test
        func part2_intro5() throws {
            let problem = try CurrentPuzzle(largeExample)
            #expect(problem.solvePart2() == 1_206)
        }


        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 1_549_354)
            #expect(problem.solvePart2() == 937_032)
        }
    }
}
