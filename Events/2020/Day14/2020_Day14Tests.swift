import AoC_2020
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2020_Day14

private struct Day14 {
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

    @Test
    func overwritesOneAddressInAFullyFloatingRegion() async throws {
        let problem = CurrentPuzzle("""
        mask = XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
        mem[0] = 2
        mask = 000000000000000000000000000000000000
        mem[7] = 5
        """)
        #expect(try await problem.solvePart2() == 2 * (1 << 36) + 3)
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(try await problem.solvePart1() == 9_967_721_333_886)
        #expect(try await problem.solvePart2() == 4_355_897_790_573)
    }
}
