import AoC_2022
import Testing

private typealias CurrentPuzzle = AoC_2022_Day3

extension Year2022 {
    struct Day3 {
        private let example: Input = """
        vJrwpWtwJgWrhcsFMMfFFhFp
        jqHRNqRjqzjGDLGLrsFMfFZSrLrFZsSL
        PmmdzqPrVvPwwTWBwg
        wMqvLMZHhHMvwLHjbvcjnnSBnvTQFn
        ttgJtRGJQctTZtZT
        CrZsJsPPZsGzwwsLwLmpwMDw
        """

        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart1() == 157)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart2() == 70)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 7763)
            #expect(try await problem.solvePart2() == 2569)
        }
    }
}
