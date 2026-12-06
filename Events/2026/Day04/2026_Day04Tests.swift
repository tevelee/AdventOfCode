import AoC_2026
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2026_Day4
extension CurrentPuzzle: Puzzle {}

private struct Day4 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("""
        rgbrgbrgbr
        ?rv
        o??v???y
        ??bg?v??
        ??b?????
        ???
        """)
        #expect(problem.solvePart1() == 16)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle("""
        rro??
        ?g
        ?g???
        ??r?????
        ??g?
        ??
        yy?v?o
        ???v
        b?g??
        ?y??v?or
        ????r?o
        ??
        ?????
        ?r??v?r
        """)
        #expect(problem.solvePart2() == 16)
    }

    @Suite(.tags(.live), .serialized)
    struct Day4Live {
        private let problem: CurrentPuzzle
        init() async throws {
            problem = try await CurrentPuzzle()
        }
        
        @Test("Day 4 Part 1")
        func part1() {
            #expect(problem.solvePart1() == 8046)
        }
        
        @Test("Day 4 Part 2")
        func part2() {
            #expect(problem.solvePart2() == 1855)
        }
    }
}
