import AoC_2026
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2026_Day1
extension CurrentPuzzle: Puzzle {}

private struct Day1 {
    @Suite
    struct Intro {
        private let problem: CurrentPuzzle
        init() throws {
            problem = try CurrentPuzzle("""
            57
            57
            55
            57
            76
            78
            57
            45
            43
            78
            43
            76
            43
            78
            57
            45
            57
            76
            43
            43
            76
            """)
        }
        
        @Test
        func part1_intro() throws {
            #expect(problem.solvePart1() == 186_276)
        }

        @Test
        func part2_intro() throws {
            #expect(problem.solvePart2() == 193_050)
        }
    }

    @Suite(.tags(.live), .serialized)
    struct Day1Live {
        private let problem: CurrentPuzzle
        init() async throws {
            problem = try await CurrentPuzzle()
        }
        
        @Test("Day 1 Part 1")
        func part1() {
            #expect(problem.solvePart1() == 36_376_469)
        }
        
        @Test("Day 1 Part 2")
        func part2() {
            #expect(problem.solvePart2() == 284_762_202)
        }
    }
}
