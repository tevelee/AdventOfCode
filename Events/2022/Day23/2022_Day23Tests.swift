import AoC_2022
import XCTest

final class Day23: XCTestCase {
    func test_day23_intro1() throws {
        let problem = try AoC_2022_Day23("""
        .....
        ..##.
        ..#..
        .....
        ..##.
        .....
        """)
        let part1 = problem.solvePart1()
        XCTAssertEqual(part1, 25)
        let part2 = problem.solvePart2()
        XCTAssertEqual(part2, 4)
    }

    func test_day23_intro2() throws {
        let problem = try AoC_2022_Day23("""
        ....#..
        ..###.#
        #...#.#
        .#...##
        #.###..
        ##.#.##
        .#..#..
        """)
        let part1 = problem.solvePart1()
        XCTAssertEqual(part1, 110)
        let part2 = problem.solvePart2()
        XCTAssertEqual(part2, 20)
    }

    func test_day23() throws {
        let problem = try AoC_2022_Day23(file("2022_Day23"))

        var answer = 4208
        var result = problem.solvePart1()
        XCTAssertEqual(result, answer)
        print("Day23 / Part1 solution: \(answer)")

        answer = 1016
        result = problem.solvePart2()
        XCTAssertEqual(result, answer)
        print("Day23 / Part2 solution: \(answer)")
    }
}
