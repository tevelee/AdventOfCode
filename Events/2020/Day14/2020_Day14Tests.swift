import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day14

extension Year2020 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day14 {
        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle("""
            mask = XXXXXXXXXXXXXXXXXXXXXXXXXXXXX1XXXX0X
            mem[8] = 11
            mem[7] = 101
            mem[8] = 0
            """)
            #expect(try await problem.solvePart1() == 165)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle("""
            mask = 000000000000000000000000000000X1001X
            mem[42] = 100
            mask = 00000000000000000000000000000000X0XX
            mem[26] = 1
            """)
            #expect(try await problem.solvePart2() == 208)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 9_967_721_333_886)
            #expect(try await problem.solvePart2() == 4_355_897_790_573)
        }
    }
}
