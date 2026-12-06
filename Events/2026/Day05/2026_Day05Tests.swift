import AoC_2026
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2026_Day5
extension CurrentPuzzle: Puzzle {}

private struct Day5 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("[9] [*9] [/2] [1->9] [oct] [bksp]")
        #expect(problem.solvePart1() == 4268)
    }

    @Test
    func part1_includesShorterSequences() throws {
        let problem = try CurrentPuzzle("[12]")
        #expect(problem.solvePart1() == 12 + 1212 + 121212)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle("[9] [*9] [/2] [1->9] [oct] [bksp]")
        #expect(problem.solvePart2() == 35_332_647)
    }

    @Test
    func part2_ignoresPressesThatExceedFourDigits() throws {
        let problem = try CurrentPuzzle("[9999] [10000] [bksp]")
        #expect(problem.solvePart2() == 9 + 99 + 999 + 9999)
    }

    @Test
    func part2_ignoresProductsTooLargeForAnInt() throws {
        let problem = try CurrentPuzzle("[9999] [*999999999999999999]")
        #expect(problem.solvePart2() == 9999)
    }

    @Suite(.tags(.live), .serialized)
    struct Day5Live {
        private let problem: CurrentPuzzle

        init() async throws {
            problem = try await CurrentPuzzle()
        }

        @Test("Day 5 Part 1")
        func part1() {
            #expect(problem.solvePart1() == 26_341)
        }

        @Test("Day 5 Part 2")
        func part2() {
            #expect(problem.solvePart2() == 40_190_719)
        }
    }
}
