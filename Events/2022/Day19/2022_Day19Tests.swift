import AoC_2022
import XCTest

final class Day19: XCTestCase {
    func test_day19_intro() async throws {
        let problem = try AoC_2022_Day19("""
        Blueprint 1: Each ore robot costs 4 ore. Each clay robot costs 2 ore. Each obsidian robot costs 3 ore and 14 clay. Each geode robot costs 2 ore and 7 obsidian.
        Blueprint 2: Each ore robot costs 2 ore. Each clay robot costs 3 ore. Each obsidian robot costs 3 ore and 8 clay. Each geode robot costs 3 ore and 12 obsidian.
        """)
        let part1 = problem.solvePart1()
        XCTAssertEqual(part1, 33)
        let part2 = problem.solvePart2()
        XCTAssertEqual(part2, 56 * 62)
    }

    func test_day19() async throws {
        let problem = try AoC_2022_Day19(file("2022_Day19"))

        var answer = 1150
        var result = problem.solvePart1()
        XCTAssertEqual(result, answer)
        print("Day19 / Part1 solution: \(answer)")

        answer = 37367
        result = problem.solvePart2()
        XCTAssertEqual(result, answer)
        print("Day19 / Part2 solution: \(answer)")
    }
}
