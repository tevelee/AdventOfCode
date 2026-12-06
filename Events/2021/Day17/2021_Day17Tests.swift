import AoC_2021
import XCTest

final class Day17: XCTestCase {
    func test_day17_intro() {
        let problem = AoC_2021_Day17("target area: x=20..30, y=-10..-5")
        XCTAssertEqual(problem.solvePart1(), 45)
        XCTAssertEqual(problem.solvePart2(), 112)
    }

    func test_day17() throws {
        let problem = try AoC_2021_Day17(url(for: "2021_Day17"))
        let part1 = problem.solvePart1()
        XCTAssertEqual(part1, 35511)
        print("Day17 / Part1 solution: \(part1)")
        let part2 = problem.solvePart2()
        XCTAssertEqual(part2, 3282)
        print("Day17 / Part2 solution: \(part2)")
    }
}
