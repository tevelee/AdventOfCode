import AoC_2022
import XCTest

final class Day4: XCTestCase {
    func test_day4_intro() async throws {
        let problem = AoC_2022_Day4("""
        2-4,6-8
        2-3,4-5
        5-7,7-9
        2-8,3-7
        6-6,4-6
        2-6,4-8
        """)
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 2)
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 4)
    }

    func test_day4() async throws {
        let problem = try AoC_2022_Day4(file("2022_Day04"))

        var answer = 534
        var result = try await problem.solvePart1()
        XCTAssertEqual(result, answer)
        print("Day4 / Part1 solution: \(answer)")

        answer = 841
        result = try await problem.solvePart2()
        XCTAssertEqual(result, answer)
        print("Day4 / Part2 solution: \(answer)")
    }
}
