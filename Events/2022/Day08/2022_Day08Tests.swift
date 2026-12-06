import AoC_2022
import XCTest

final class Day8: XCTestCase {
    func test_day8_intro() throws {
        let problem = AoC_2022_Day8("""
        30373
        25512
        65332
        33549
        35390
        """)
        let part1 = try problem.solvePart1()
        XCTAssertEqual(part1, 21)
        let part2 = try problem.solvePart2()
        XCTAssertEqual(part2, 8)
    }

    func test_day8() throws {
        let problem = try AoC_2022_Day8(file("2022_Day08"))

        var answer = 1796
        var result = try problem.solvePart1()
        XCTAssertEqual(result, answer)
        print("Day8 / Part1 solution: \(answer)")

        answer = 288120
        result = try problem.solvePart2()
        XCTAssertEqual(result, answer)
        print("Day8 / Part2 solution: \(answer)")
    }
}
