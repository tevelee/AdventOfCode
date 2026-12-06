import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day3

extension Year2020 {
    struct Day3 {
        private let example: Input = """
        ..##.......
        #...#...#..
        .#....#..#.
        ..#.#...#.#
        .#...##..#.
        ..#.##.....
        .#.#.#....#
        .#........#
        #.##...#...
        #...##....#
        .#..#...#.#
        """

        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart1() == 7)
        }

        @Test
        func rightOneDownOne() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.treesEncountered(right: 1) == 2)
        }

        @Test
        func rightFiveDownOne() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.treesEncountered(right: 5) == 3)
        }

        @Test
        func rightSevenDownOne() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.treesEncountered(right: 7) == 4)
        }

        @Test
        func rightOneDownTwo() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.treesEncountered(right: 1, down: 2) == 2)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart2() == 336)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 299)
            #expect(try await problem.solvePart2() == 3_621_285_278)
        }
    }
}
