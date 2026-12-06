import AoC_2020
import XCTest

final class Day5: XCTestCase {
    func test_day5() async throws {
        let problem = try AoC_2020_Day5(url(for: "2020_Day05"))
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 880)
        print("Day5 / Part1 solution: \(part1)")
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 731)
        print("Day5 / Part2 solution: \(part2)")
    }
}
