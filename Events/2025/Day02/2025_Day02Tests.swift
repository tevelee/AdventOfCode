import AoC_2025
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2025_Day2

extension Year2025 {
    @MainActor
    struct Day2 {
        private let example: Input = """
        11-22,95-115,998-1012,1188511880-1188511890,222220-222224,
        1698522-1698528,446443-446449,38593856-38593862,565653-565659,
        824824821-824824827,2121212118-2121212124
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 1_227_775_554)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 4_174_379_265)
        }

        @Test
        func part2_singleDigitIDs() throws {
            let problem = try CurrentPuzzle("1-9")
            #expect(problem.solvePart2() == 0)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 38_310_256_125)
            #expect(problem.solvePart2() == 58_961_152_806)
        }
    }
}
