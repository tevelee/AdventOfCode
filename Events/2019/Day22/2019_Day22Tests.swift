import AoC_2019
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2019_Day22

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day22 {
        private let example: Input = """
        deal with increment 7
        deal into new stack
        deal into new stack
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1(deckSize: 10, card: 3) == 1)
        }

        @Test
        func part2_cardAtPosition() throws {
            let problem = try CurrentPuzzle(example)
            #expect((0..<10).map { problem.solvePart2(deckSize: 10, repetitions: 1, position: $0) } == [0, 3, 6, 9, 2, 5, 8, 1, 4, 7])
        }

        @Test
        func newStack() throws {
            let problem = try CurrentPuzzle("deal into new stack")
            #expect((0..<10).map { problem.solvePart2(deckSize: 10, repetitions: 1, position: $0) } == [9, 8, 7, 6, 5, 4, 3, 2, 1, 0])
        }

        @Test
        func positiveCut() throws {
            let problem = try CurrentPuzzle("cut 3")
            #expect((0..<10).map { problem.solvePart2(deckSize: 10, repetitions: 1, position: $0) } == [3, 4, 5, 6, 7, 8, 9, 0, 1, 2])
        }

        @Test
        func negativeCut() throws {
            let problem = try CurrentPuzzle("cut -4")
            #expect((0..<10).map { problem.solvePart2(deckSize: 10, repetitions: 1, position: $0) } == [6, 7, 8, 9, 0, 1, 2, 3, 4, 5])
        }

        @Test
        func incrementThree() throws {
            let problem = try CurrentPuzzle("deal with increment 3")
            #expect((0..<10).map { problem.solvePart2(deckSize: 10, repetitions: 1, position: $0) } == [0, 7, 4, 1, 8, 5, 2, 9, 6, 3])
        }

        @Test
        func cutThenDeal() throws {
            let problem = try CurrentPuzzle("""
            cut 6
            deal with increment 7
            deal into new stack
            """)
            #expect((0..<10).map { problem.solvePart2(deckSize: 10, repetitions: 1, position: $0) } == [3, 0, 7, 4, 1, 8, 5, 2, 9, 6])
        }

        @Test
        func dealThenCut() throws {
            let problem = try CurrentPuzzle("""
            deal with increment 7
            deal with increment 9
            cut -2
            """)
            #expect((0..<10).map { problem.solvePart2(deckSize: 10, repetitions: 1, position: $0) } == [6, 3, 0, 7, 4, 1, 8, 5, 2, 9])
        }

        @Test
        func tenShuffles() throws {
            let problem = try CurrentPuzzle("""
            deal into new stack
            cut -2
            deal with increment 7
            cut 8
            cut -4
            deal with increment 7
            cut 3
            deal with increment 9
            deal with increment 3
            cut -1
            """)
            #expect((0..<10).map { problem.solvePart2(deckSize: 10, repetitions: 1, position: $0) } == [9, 2, 5, 8, 1, 4, 7, 0, 3, 6])
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(deckSize: 10_007, card: 2019) == 2604)
            #expect(problem.solvePart2(deckSize: 119_315_717_514_047, repetitions: 101_741_582_076_661, position: 2020) == 79_608_410_258_462)
        }
    }
}
