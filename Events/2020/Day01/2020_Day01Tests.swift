import AoC_2020
import XCTest

final class Day1: XCTestCase {
    func test_day1() async throws {
        let problem = try AoC_2020_Day1(url(for: "2020_Day01"))
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 1007331)
        print("Day1 / Part1 solution: \(part1)")
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 48914340)
        print("Day1 / Part2 solution: \(part2)")
    }
}
