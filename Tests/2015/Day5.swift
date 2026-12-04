import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day5
extension CurrentPuzzle: Puzzle {}

private struct Day5 {
    @Test
    func part1_intro1() async throws {
        let problem = CurrentPuzzle("ugknbfddgicrmopn")
        #expect(try await problem.solvePart1() == 1)
    }

    @Test
    func part1_intro2() async throws {
        let problem = CurrentPuzzle("aaa")
        #expect(try await problem.solvePart1() == 1)
    }

    @Test
    func part1_intro3() async throws {
        let problem = CurrentPuzzle("jchzalrnumimnmhp")
        #expect(try await problem.solvePart1() == 0)
    }

    @Test
    func part1_intro4() async throws {
        let problem = CurrentPuzzle("haegwjzuvuyypxyu")
        #expect(try await problem.solvePart1() == 0)
    }

    @Test
    func part1_intro5() async throws {
        let problem = CurrentPuzzle("dvszwmarrgswjxmb")
        #expect(try await problem.solvePart1() == 0)
    }

    @Test
    func part2_intro1() async throws {
        let problem = CurrentPuzzle("qjhvhtzxzqqjkmpb")
        #expect(try await problem.solvePart2() == 1)
    }

    @Test
    func part2_intro2() async throws {
        let problem = CurrentPuzzle("xxyxx")
        #expect(try await problem.solvePart2() == 1)
    }

    @Test
    func part2_intro3() async throws {
        let problem = CurrentPuzzle("uurcxstgmygtbstg")
        #expect(try await problem.solvePart2() == 0)
    }

    @Test
    func part2_intro4() async throws {
        let problem = CurrentPuzzle("ieodomkazucvgmuy")
        #expect(try await problem.solvePart2() == 0)
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle()
        #expect(try await problem.solvePart1() == 238)
        #expect(try await problem.solvePart2() == 69)
    }
}
