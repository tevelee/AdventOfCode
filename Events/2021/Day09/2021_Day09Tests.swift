import AoC_2021
import XCTest

final class Day9: XCTestCase {
    func test_day9_intro() async throws {
        let problem = AoC_2021_Day9("""
        2199943210
        3987894921
        9856789892
        8767896789
        9899965678
        """)
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 15)
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 1134)
    }

    func test_day9() async throws {
        let problem = try AoC_2021_Day9(url(for: "2021_Day09"))
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 508)
        print("Day9 / Part1 solution: \(part1)")
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 1564640)
        print("Day9 / Part2 solution: \(part2)")
    }
}
