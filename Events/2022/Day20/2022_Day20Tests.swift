import AoC_2022
import XCTest

final class Day20: XCTestCase {
    func test_day20_intro() throws {
        let problem = try AoC_2022_Day20("""
        1
        2
        -3
        3
        -2
        0
        4
        """)
        let part1 = problem.solvePart1()
        XCTAssertEqual(part1, 3)
        let part2 = problem.solvePart2()
        XCTAssertEqual(part2, 1623178306)
    }

    func test_day20() throws {
        let problem = try AoC_2022_Day20(file("2022_Day20"))

        var answer = 13883
        var result = problem.solvePart1()
        XCTAssertEqual(result, answer)
        print("Day20 / Part1 solution: \(answer)")

        answer = 19185967576920
        result = problem.solvePart2()
        XCTAssertEqual(result, answer)
        print("Day20 / Part2 solution: \(answer)")
    }
}
