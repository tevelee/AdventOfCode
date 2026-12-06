import AoC_2022
import Testing

private typealias CurrentPuzzle = AoC_2022_Day24

extension Year2022 {
    struct Day24 {
        private let smallExample: Input = """
        #.#####
        #.....#
        #>....#
        #.....#
        #...v.#
        #.....#
        #####.#
        """

        private let largeExample: Input = """
        #.######
        #>>.<^<#
        #.<..<<#
        #>v.><>#
        #<^v^^>#
        ######.#
        """

        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle(smallExample)
            #expect(problem.solvePart1() == 10)
        }

        @Test
        func part2_intro1() throws {
            let problem = try CurrentPuzzle(smallExample)
            #expect(problem.solvePart2() == 30)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle(largeExample)
            #expect(problem.solvePart1() == 18)
        }

        @Test
        func part2_intro2() throws {
            let problem = try CurrentPuzzle(largeExample)
            #expect(problem.solvePart2() == 54)
        }

        @Test
        func entranceStaysBlockedEveryMinute() throws {
            let problem = try CurrentPuzzle("""
            #.#
            #^#
            #.#
            """)
            #expect(problem.solvePart1() == 0)
            #expect(problem.solvePart2() == 0)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 299)
            #expect(problem.solvePart2() == 899)
        }
    }
}
