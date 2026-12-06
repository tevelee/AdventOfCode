import AoC_2021
import XCTest

final class Day2: XCTestCase {
    func test_day2_intro() async throws {
        let problem = AoC_2021_Day2("""
        forward 5
        down 5
        forward 8
        up 3
        down 8
        forward 2
        """)
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 150)
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 900)
    }

    func test_day2() async throws {
        let problem = try AoC_2021_Day2(url(for: "2021_Day02"))
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 2187380)
        print("Day2 / Part1 solution: \(part1)")
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 2086357770)
        print("Day2 / Part2 solution: \(part2)")
    }
}
