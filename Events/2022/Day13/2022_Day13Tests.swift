import AoC_2022
import Testing

private typealias CurrentPuzzle = AoC_2022_Day13

extension Year2022 {
    struct Day13 {
        private let example: Input = """
        [1,1,3,1,1]
        [1,1,5,1,1]

        [[1],[2,3,4]]
        [[1],4]

        [9]
        [[8,7,6]]

        [[4,4],4,4]
        [[4,4],4,4,4]

        [7,7,7,7]
        [7,7,7]

        []
        [3]

        [[[]]]
        [[]]

        [1,[2,[3,[4,[5,6,7]]]],8,9]
        [1,[2,[3,[4,[5,6,0]]]],8,9]
        """

        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart1() == 13)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart2() == 140)
        }

        @Test
        func part2_dividersFollowEquivalentPackets() async throws {
            let problem = CurrentPuzzle("[2]\n[[6]]")
            #expect(try await problem.solvePart2() == 8)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 4643)
            #expect(try await problem.solvePart2() == 21_614)
        }
    }
}
