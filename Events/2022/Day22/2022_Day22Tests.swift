import AoC_2022
import XCTest

final class Day22: XCTestCase {
    func test_day22_intro() throws {
        let problem = try AoC_2022_Day22("""
                ...#
                .#..
                #...
                ....
        ...#.......#
        ........#...
        ..#....#....
        ..........#.
                ...#....
                .....#..
                .#......
                ......#.

        10R5L5R10L4R5L5
        """)
        let part1 = problem.solvePart1()
        XCTAssertEqual(part1, 6032)
        let part2 = problem.solvePart2()
        XCTAssertEqual(part2, 5031)
    }

    func test_day22() throws {
        let problem = try AoC_2022_Day22(file("2022_Day22"))

        var answer = 56372
        var result = problem.solvePart1()
        XCTAssertEqual(result, answer)
        print("Day22 / Part1 solution: \(answer)")

        answer = 197047
        result = problem.solvePart2()
        XCTAssertEqual(result, answer)
        print("Day22 / Part2 solution: \(answer)")
    }
}
