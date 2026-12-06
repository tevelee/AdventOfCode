import AoC_2021
import XCTest

final class Day6: XCTestCase {
    func test_day6_intro() {
        let problem = AoC_2021_Day6("3,4,3,1,2")
        XCTAssertEqual(problem.solvePart1(), 5934)
        XCTAssertEqual(problem.solvePart2(), 26984457539)
    }

    func test_day6() throws {
        let problem = try AoC_2021_Day6(url(for: "2021_Day06"))
        let part1 = problem.solvePart1()
        XCTAssertEqual(part1, 352195)
        print("Day6 / Part1 solution: \(part1)")
        let part2 = problem.solvePart2()
        XCTAssertEqual(part2, 1600306001288)
        print("Day6 / Part2 solution: \(part2)")
    }
}
