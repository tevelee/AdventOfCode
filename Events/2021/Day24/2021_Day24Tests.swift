import AoC_2021
import XCTest

final class Day24: XCTestCase {
    func test_day24() async throws {
        let problem = try AoC_2021_Day24(url(for: "2021_Day24"))
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 99911993949684)
        print("Day21 / Part1 solution: \(part1)")
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 62911941716111)
        print("Day21 / Part2 solution: \(part2)")
    }
}
