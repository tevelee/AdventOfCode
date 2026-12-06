import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day9

extension Year2020 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day9 {
        private let example: Input = """
        35
        20
        15
        25
        47
        40
        62
        55
        65
        95
        102
        117
        150
        182
        127
        219
        299
        277
        309
        576
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1(preambleLength: 5) == 127)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2(preambleLength: 5) == 62)
        }

        private let preamble: Input = "20\n1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14\n15\n16\n17\n18\n19\n21\n22\n23\n24\n25"
        private let preambleFollowedBy45: Input = "20\n1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14\n15\n16\n17\n18\n19\n21\n22\n23\n24\n25\n45"

        @Test
        func sumOfOneAndTwentyFive() throws {
            let problem = try CurrentPuzzle(preamble)
            #expect(problem.isValidNext(26, preambleLength: 25))
        }

        @Test
        func sumOfTheLargestPair() throws {
            let problem = try CurrentPuzzle(preamble)
            #expect(problem.isValidNext(49, preambleLength: 25))
        }

        @Test
        func exceedsEveryPair() throws {
            let problem = try CurrentPuzzle(preamble)
            #expect(!problem.isValidNext(100, preambleLength: 25))
        }

        @Test
        func cannotUseTwentyFiveTwice() throws {
            let problem = try CurrentPuzzle(preamble)
            #expect(!problem.isValidNext(50, preambleLength: 25))
        }

        @Test
        func pairRemainsInWindow() throws {
            let problem = try CurrentPuzzle(preambleFollowedBy45)
            #expect(problem.isValidNext(26, preambleLength: 25))
        }

        @Test
        func twentyHasLeftTheWindow() throws {
            let problem = try CurrentPuzzle(preambleFollowedBy45)
            #expect(!problem.isValidNext(65, preambleLength: 25))
        }

        @Test
        func fortyFivePairsWithNineteen() throws {
            let problem = try CurrentPuzzle(preambleFollowedBy45)
            #expect(problem.isValidNext(64, preambleLength: 25))
        }

        @Test
        func fortyFivePairsWithTwentyOne() throws {
            let problem = try CurrentPuzzle(preambleFollowedBy45)
            #expect(problem.isValidNext(66, preambleLength: 25))
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(preambleLength: 25) == 1_309_761_972)
            #expect(problem.solvePart2(preambleLength: 25) == 177_989_832)
        }
    }
}
