import AoC_2022
import XCTest

final class Day24: XCTestCase {
    func test_day24_intro1() throws {
        let problem = try AoC_2022_Day24("""
        #.#####
        #.....#
        #>....#
        #.....#
        #...v.#
        #.....#
        #####.#
        """)
        let part1 = problem.solvePart1()
        XCTAssertEqual(part1, 10)
        let part2 = problem.solvePart2()
        XCTAssertEqual(part2, 30)
    }

    func test_day24_intro2() throws {
        let problem = try AoC_2022_Day24("""
        #.######
        #>>.<^<#
        #.<..<<#
        #>v.><>#
        #<^v^^>#
        ######.#
        """)
        let part1 = problem.solvePart1()
        XCTAssertEqual(part1, 18)
        let part2 = problem.solvePart2()
        XCTAssertEqual(part2, 54)
    }

    func test_day24() throws {
        let problem = try AoC_2022_Day24(file("2022_Day24"))

        var answer = 299
        var result = problem.solvePart1()
        XCTAssertEqual(result, answer)
        print("Day24 / Part1 solution: \(answer)")

        answer = 899
        result = problem.solvePart2()
        XCTAssertEqual(result, answer)
        print("Day24 / Part2 solution: \(answer)")
    }
}
