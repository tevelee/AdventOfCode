import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day4
extension CurrentPuzzle: Puzzle {}

private struct Day4 {
    @Test
    func part1_intro() async throws {
        let problem = CurrentPuzzle("""
        aaaaa-bbb-z-y-x-123[abxyz]
        a-b-c-d-e-f-g-h-987[abcde]
        not-a-real-room-404[oarel]
        totally-real-room-200[decoy]
        """)
        #expect(try await problem.solvePart1() == 1514)
    }

    @Test
    func part2_intro() async throws {
        let problem = CurrentPuzzle("qzmt-zixmtkozy-ivhz-343[zimth]")
        #expect(try await problem.solvePart2(roomName: "very encrypted name") == 343)
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle()
        #expect(try await problem.solvePart1() == 245_102)
        #expect(try await problem.solvePart2() == 324)
    }
}
