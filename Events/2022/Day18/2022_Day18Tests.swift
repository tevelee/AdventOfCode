import AoC_2022
import XCTest

final class Day18: XCTestCase {
    func test_day18_intro() async throws {
        let problem = try AoC_2022_Day18("""
        2,2,2
        1,2,2
        3,2,2
        2,1,2
        2,3,2
        2,2,1
        2,2,3
        2,2,4
        2,2,6
        1,2,5
        3,2,5
        2,1,5
        2,3,5
        """)
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 64)
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 58)
    }

    func test_day18() async throws {
        let problem = try AoC_2022_Day18(file("2022_Day18"))

        var answer = 4460
        var result = try await problem.solvePart1()
        XCTAssertEqual(result, answer)
        print("Day18 / Part1 solution: \(answer)")

        answer = 2498
        result = try await problem.solvePart2()
        XCTAssertEqual(result, answer)
        print("Day18 / Part2 solution: \(answer)")
    }
}
