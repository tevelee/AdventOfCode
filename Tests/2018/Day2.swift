import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day2
extension CurrentPuzzle: Puzzle {}

private struct Day2 {
    @Test
    func part1_intro() async throws {
        let problem = CurrentPuzzle("""
        abcdef
        bababc
        abbcde
        abcccd
        aabcdd
        abcdee
        ababab
        """)
        #expect(try await problem.solvePart1() == 12)
    }

    @Test
    func part2_intro() async throws {
        let problem = CurrentPuzzle("""
        abcde
        fghij
        klmno
        pqrst
        fguij
        axcye
        wvxyz
        """)
        #expect(try await problem.solvePart2() == "fgij")
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle()
        #expect(try await problem.solvePart1() == 6000)
        #expect(try await problem.solvePart2() == "pbykrmjmizwhxlqnasfgtycdv")
    }
}
