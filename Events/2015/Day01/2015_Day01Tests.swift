import AoC_2015
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2015_Day1

@Suite(.disabled("Puzzle solution pending"))
private struct Day1 {
    @Test
    func part1_intro1() async throws {
        let problem = CurrentPuzzle("(())")
        #expect(try await problem.solvePart1() == 0)
    }

    @Test
    func part1_intro2() async throws {
        let problem = CurrentPuzzle("(()(()(")
        #expect(try await problem.solvePart1() == 3)
    }

    @Test
    func part1_intro3() async throws {
        let problem = CurrentPuzzle(")())())")
        #expect(try await problem.solvePart1() == -3)
    }

    @Test
    func part2_intro1() async throws {
        let problem = CurrentPuzzle(")")
        #expect(try await problem.solvePart2() == 1)
    }

    @Test
    func part2_intro2() async throws {
        let problem = CurrentPuzzle("()())")
        #expect(try await problem.solvePart2() == 5)
    }

    @Test
    func part1_alternating() async throws {
        let problem = CurrentPuzzle("()()")
        #expect(try await problem.solvePart1() == 0)
    }

    @Test
    func part1_threeOpenings() async throws {
        let problem = CurrentPuzzle("(((")
        #expect(try await problem.solvePart1() == 3)
    }

    @Test
    func part1_climbFromBasement() async throws {
        let problem = CurrentPuzzle("))(((((")
        #expect(try await problem.solvePart1() == 3)
    }

    @Test
    func part1_endBelowGround() async throws {
        let problem = CurrentPuzzle("())")
        #expect(try await problem.solvePart1() == -1)
    }

    @Test
    func part1_climbOneFloor() async throws {
        let problem = CurrentPuzzle("))(")
        #expect(try await problem.solvePart1() == -1)
    }

    @Test
    func part1_threeClosings() async throws {
        let problem = CurrentPuzzle(")))")
        #expect(try await problem.solvePart1() == -3)
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(try await problem.solvePart1() == 138)
        #expect(try await problem.solvePart2() == 1771)
    }
}
