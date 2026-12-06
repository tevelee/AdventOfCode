import AoC_2021
import XCTest

final class Day7: XCTestCase {
    func test_day7_intro() {
        let problem = AoC_2021_Day7("16,1,2,0,4,2,7,1,2,14")
        XCTAssertEqual(problem.solvePart1(), 37)
        XCTAssertEqual(problem.solvePart2(), 168)
    }

    func test_day7() throws {
        let problem = try AoC_2021_Day7(url(for: "2021_Day07"))
        let part1 = problem.solvePart1()
        XCTAssertEqual(part1, 336131)
        print("Day7 / Part1 solution: \(part1)")
        let part2 = problem.solvePart2()
        XCTAssertEqual(part2, 92676646)
        print("Day7 / Part2 solution: \(part2)")
    }
}
