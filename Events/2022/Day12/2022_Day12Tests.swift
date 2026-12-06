import AoC_2022
import XCTest

final class Day12: XCTestCase {
    func test_day12_intro() throws {
        let problem = try AoC_2022_Day12("""
        Sabqponm
        abcryxxl
        accszExk
        acctuvwj
        abdefghi
        """)
        let part1 = problem.solvePart1()
        XCTAssertEqual(part1, 31)
        let part2 = problem.solvePart2()
        XCTAssertEqual(part2, 29)
    }

    func test_day12() throws {
        let problem = try AoC_2022_Day12(file("2022_Day12"))

        var answer = 462
        var result = problem.solvePart1()
        XCTAssertEqual(result, answer)
        print("Day12 / Part1 solution: \(answer)")

        answer = 451
        result = problem.solvePart2()
        XCTAssertEqual(result, answer)
        print("Day12 / Part2 solution: \(answer)")
    }
}
