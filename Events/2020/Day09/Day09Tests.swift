@testable import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day9
extension CurrentPuzzle: Puzzle {}

@Suite(.disabled("Puzzle solution pending"))
private struct Day9 {
    private let example: Input = """
    35
    20
    15
    25
    47
    40
    62
    55
    65
    95
    102
    117
    150
    182
    127
    219
    299
    277
    309
    576
    """

    @Test
    func part1_intro() async throws {
        let problem = CurrentPuzzle(example, preambleLength: 5)
        #expect(try await problem.solvePart1() == 127)
    }

    @Test
    func part2_intro() async throws {
        let problem = CurrentPuzzle(example, preambleLength: 5)
        #expect(try await problem.solvePart2() == 62)
    }

    @Test
    func initialWindow() async throws {
        let problem = CurrentPuzzle("20\n1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14\n15\n16\n17\n18\n19\n21\n22\n23\n24\n25")
        #expect(try await problem.isValidNext(26))
        #expect(try await problem.isValidNext(49))
        #expect(try await !problem.isValidNext(100))
        #expect(try await !problem.isValidNext(50))
    }

    @Test
    func windowAfterFortyFive() async throws {
        let problem = CurrentPuzzle("20\n1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14\n15\n16\n17\n18\n19\n21\n22\n23\n24\n25\n45")
        #expect(try await problem.isValidNext(26))
        #expect(try await !problem.isValidNext(65))
        #expect(try await problem.isValidNext(64))
        #expect(try await problem.isValidNext(66))
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle()
        #expect(try await problem.solvePart1() == 1_309_761_972)
        #expect(try await problem.solvePart2() == 177_989_832)
    }
}
