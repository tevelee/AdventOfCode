import AoC_2023
import Testing

private typealias CurrentPuzzle = AoC_2023_Day5

extension Year2023 {
    struct Day5 {
        private let example: Input = """
        seeds: 79 14 55 13

        seed-to-soil map:
        50 98 2
        52 50 48

        soil-to-fertilizer map:
        0 15 37
        37 52 2
        39 0 15

        fertilizer-to-water map:
        49 53 8
        0 11 42
        42 0 7
        57 7 4

        water-to-light map:
        88 18 7
        18 25 70

        light-to-temperature map:
        45 77 23
        81 45 19
        68 64 13

        temperature-to-humidity map:
        0 69 1
        1 0 69

        humidity-to-location map:
        60 56 37
        56 93 4
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 35)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 46)
        }

        @Test(arguments: [(9, 1, 9), (10, 4, 50), (12, 4, 2), (14, 3, 2), (16, 2, 16), (9, 9, 2)])
        func mapsOnlyTheFirstMatchingRange(start: Int, length: Int, minimum: Int) throws {
            let almanac = """
            seeds: \(start) \(length)

            seed-to-location map:
            50 10 4
            0 12 4
            """
            let problem = try CurrentPuzzle(.text(almanac))
            #expect(problem.solvePart2() == minimum)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 251_346_198)
            #expect(problem.solvePart2() == 72_263_011)
        }
    }
}
