import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day22

extension Year2020 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day22 {
        private let example: Input = """
        Player 1:
        9
        2
        6
        3
        1

        Player 2:
        5
        8
        4
        7
        10
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 306)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 291)
        }

        @Test
        func repeatedDecksEndTheGame() throws {
            let problem = try CurrentPuzzle("""
            Player 1:
            43
            19

            Player 2:
            2
            29
            14
            """)
            #expect(problem.solvePart2() == 105)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 33_393)
            #expect(problem.solvePart2() == 31_963)
        }
    }
}
