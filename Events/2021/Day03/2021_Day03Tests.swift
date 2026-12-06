import AoC_2021
import XCTest

final class Day3: XCTestCase {
    func test_day3_intro() async throws {
        let problem = AoC_2021_Day3("""
        00100
        11110
        10110
        10111
        10101
        01111
        00111
        11100
        10000
        11001
        00010
        01010
        """)
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 198)
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 230)
    }

    func test_day3() async throws {
        let problem = try AoC_2021_Day3(url(for: "2021_Day03"))
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 3277364)
        print("Day3 / Part1 solution: \(part1)")
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 5736383)
        print("Day3 / Part2 solution: \(part2)")
    }
}
