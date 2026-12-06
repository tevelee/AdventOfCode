import AoC_2021
import XCTest

final class Day13: XCTestCase {
    func test_day13_intro() {
        let problem = AoC_2021_Day13("""
        6,10
        0,14
        9,10
        0,3
        10,4
        4,11
        6,0
        6,12
        4,1
        0,13
        10,12
        3,4
        3,0
        8,4
        1,10
        2,14
        8,10
        9,0

        fold along y=7
        fold along x=5
        """)
        XCTAssertEqual(problem.solvePart1(), 17)
    }

    func test_day13() throws {
        let problem = try AoC_2021_Day13(url(for: "2021_Day13"))
        let part1 = problem.solvePart1()
        XCTAssertEqual(part1, 729)
        print("Day13 / Part1 solution: \(part1)")
        let part2 = problem.solvePart2()
        XCTAssertEqual(part2, "RGZLBHFP")
        print("Day13 / Part2 solution: \(part2)")
    }
}
