import AoC_2022
import XCTest

final class Day9: XCTestCase {
    func test_day9_intro() async throws {
        let problem = AoC_2022_Day9("""
        R 4
        U 4
        L 3
        D 1
        R 4
        D 1
        L 5
        R 2
        """)
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 13)
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 1)
    }

    func test_day9_intro2() async throws {
        let problem = AoC_2022_Day9("""
        R 5
        U 8
        L 8
        D 3
        R 17
        D 10
        L 25
        U 20
        """)
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 88)
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 36)
    }

    func test_day9() async throws {
        let problem = try AoC_2022_Day9(file("2022_Day09"))

        var answer = 5960
        var result = try await problem.solvePart1()
        XCTAssertEqual(result, answer)
        print("Day9 / Part1 solution: \(answer)")

        answer = 2327
        result = try await problem.solvePart2()
        XCTAssertEqual(result, answer)
        print("Day9 / Part2 solution: \(answer)")
    }
}
