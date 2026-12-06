import AoC_2022
import XCTest

final class Day17: XCTestCase {
    func test_day17_intro() throws {
        let problem = try AoC_2022_Day17("""
        >>><<><>><<<>><>>><<<>>><<<><<<>><>><<>>
        """)
        let part1 = problem.solvePart1()
        XCTAssertEqual(part1, 3068)
        let part2 = problem.solvePart2()
        XCTAssertEqual(part2, 1_514_285_714_288)
    }

    func test_day17() throws {
        let problem = try AoC_2022_Day17(file("2022_Day17"))

        var answer = 3083
        var result = problem.solvePart1()
        XCTAssertEqual(result, answer)
        print("Day17 / Part1 solution: \(answer)")

        answer = 1532183908048
        result = problem.solvePart2()
        XCTAssertEqual(result, answer)
        print("Day17 / Part2 solution: \(answer)")
    }
}
