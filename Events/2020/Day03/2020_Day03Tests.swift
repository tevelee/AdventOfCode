import AoC_2020
import XCTest

final class Day3: XCTestCase {
    func test_day3() async throws {
        let problem = try AoC_2020_Day3(url(for: "2020_Day03"))
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 299)
        print("Day3 / Part1 solution: \(part1)")
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 3621285278)
        print("Day3 / Part2 solution: \(part2)")
    }
}
