import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day16

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day16 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("""
            Before: [3, 2, 1, 1]
            9 2 1 2
            After:  [3, 2, 2, 1]
            """)
            #expect(problem.solvePart1() == 1)
        }

        @Test
        func executesIdentifiedOpcodes() throws {
            let problem = try CurrentPuzzle("""
            Before: [0, 0, 0, 1]
            0 3 3 0
            After:  [2, 0, 0, 1]

            Before: [0, 0, 0, 1]
            1 3 1 0
            After:  [2, 0, 0, 1]

            Before: [0, 0, 3, 0]
            2 2 2 0
            After:  [9, 0, 3, 0]

            Before: [0, 0, 0, 1]
            3 3 2 0
            After:  [2, 0, 0, 1]

            Before: [0, 2, 0, 3]
            4 3 1 0
            After:  [2, 2, 0, 3]

            Before: [0, 0, 0, 3]
            5 3 2 0
            After:  [2, 0, 0, 3]

            Before: [0, 2, 3, 0]
            6 1 2 0
            After:  [3, 2, 3, 0]

            Before: [0, 0, 2, 0]
            7 2 3 0
            After:  [3, 0, 2, 0]

            Before: [1, 0, 2, 0]
            8 0 2 0
            After:  [1, 0, 2, 0]

            Before: [0, 0, 0, 0]
            9 2 0 0
            After:  [2, 0, 0, 0]

            Before: [0, 0, 2, 0]
            10 3 2 0
            After:  [1, 0, 2, 0]

            Before: [0, 3, 2, 0]
            11 2 1 0
            After:  [1, 3, 2, 0]

            Before: [2, 0, 0, 1]
            12 0 3 0
            After:  [1, 0, 0, 1]

            Before: [0, 0, 0, 2]
            13 2 3 0
            After:  [1, 0, 0, 2]

            Before: [2, 0, 3, 0]
            14 0 2 0
            After:  [1, 0, 3, 0]

            Before: [2, 0, 0, 2]
            15 0 3 0
            After:  [1, 0, 0, 2]


            9 3 0 1
            2 1 1 0
            1 0 2 0
            """)
            #expect(problem.solvePart2() == 11)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 500)
            #expect(problem.solvePart2() == 533)
        }
    }
}
