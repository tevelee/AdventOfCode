import AoC_2021
import XCTest

final class Day5: XCTestCase {
    func test_day5_intro() async throws {
        let problem = AoC_2021_Day5("""
        0,9 -> 5,9
        8,0 -> 0,8
        9,4 -> 3,4
        2,2 -> 2,1
        7,0 -> 7,4
        6,4 -> 2,0
        0,9 -> 2,9
        3,4 -> 1,4
        0,0 -> 8,8
        5,5 -> 8,2
        """)
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 5)
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 12)
    }

    func test_day5() async throws {
        let problem = try AoC_2021_Day5(url(for: "2021_Day05"))
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 7380)
        print("Day5 / Part1 solution: \(part1)")
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 21373)
        print("Day5 / Part2 solution: \(part2)")
    }
}
