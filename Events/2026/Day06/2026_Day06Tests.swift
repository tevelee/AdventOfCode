import AoC_2026
import PuzzleTestSupport
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2026_Day6
extension CurrentPuzzle: Puzzle {}

private struct Day6 {
    private let example: Input = """
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(try problem.solvePart1() == 6)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(try problem.solvePart2(
            light: 7,
            references: [1: .init(11, 20), 2: .init(10, 22), 3: .init(12, 20)]
        ) == "12,22")
    }

    @Suite(.tags(.live), .serialized)
    struct Day6Live {
        private let problem: CurrentPuzzle
        init() async throws {
            problem = try await CurrentPuzzle()
        }

        @Test("Day 6 Part 1")
        func part1() throws {
            #expect(try problem.solvePart1() == 1024)
        }

        @Test("Day 6 Part 2")
        func part2() throws {
            #expect(try problem.solvePart2(
                light: 2026,
                references: [1: .init(47, 30), 2: .init(29, 59), 3: .init(56, 35)]
            ) == "34,52")
        }
    }
}
