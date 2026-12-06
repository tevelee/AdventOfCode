import AoC_2021
import XCTest

final class Day1: XCTestCase {
    func test_day1_intro() async throws {
        let problem = AoC_2021_Day1("""
        199
        200
        208
        210
        200
        207
        240
        269
        260
        263
        """)
        let part1 = try await problem.solvePart1_functional()
        XCTAssertEqual(part1, 7)
        let part2 = try await problem.solvePart2_functional()
        XCTAssertEqual(part2, 5)
    }

    func test_day1() async throws {
        let problem = try AoC_2021_Day1(url(for: "2021_Day01"))

        var answer = 1448
        var result = try await problem.solvePart1_imperative()
        XCTAssertEqual(result, answer)
        result = try await problem.solvePart1_functional()
        XCTAssertEqual(result, answer)
        result = try await problem.solvePart1_lazy()
        XCTAssertEqual(result, answer)
        print("Day1 / Part1 solution: \(answer)")

        answer = 1471
        result = try await problem.solvePart2_imperative()
        XCTAssertEqual(result, answer)
        result = try await problem.solvePart2_functional()
        XCTAssertEqual(result, answer)
        result = try await problem.solvePart2_lazy()
        XCTAssertEqual(result, answer)
        print("Day1 / Part2 solution: \(answer)")
    }
}
