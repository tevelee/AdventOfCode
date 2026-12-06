import AoC_2020
import XCTest

final class Day2: XCTestCase {
    func test_day2() async throws {
        let problem = try AoC_2020_Day2(url(for: "2020_Day02"))
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 445)
        print("Day2 / Part1 solution: \(part1)")
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 491)
        print("Day2 / Part2 solution: \(part2)")
    }
}
