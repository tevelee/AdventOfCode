import AoC_2020
import XCTest

final class Day6: XCTestCase {
    func test_day6() async throws {
        let problem = try AoC_2020_Day6(url(for: "2020_Day06"))
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 6782)
        print("Day6 / Part1 solution: \(part1)")
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 3596)
        print("Day6 / Part2 solution: \(part2)")
    }
}
