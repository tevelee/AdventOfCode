import AoC_2021
import XCTest

final class Day4: XCTestCase {
    func test_day4_intro() async throws {
        let problem = AoC_2021_Day4("""
        7,4,9,5,11,17,23,2,0,14,21,24,10,16,13,6,15,25,12,22,18,20,8,19,3,26,1

        22 13 17 11 0
        8 2 23 4 24
        21 9 14 16 7
        6 10 3 18 5
        1 12 20 15 19

        3 15 0 2 22
        9 18 13 17 5
        19 8 7 25 23
        20 11 10 24 4
        14 21 16 12 6

        14 21 17 24 4
        10 16 15 9 19
        18 8 23 26 20
        22 11 13 6 5
        2 0 12 3 7
        """)
        let part1 = try problem.solvePart1()
        XCTAssertEqual(part1, 4512)
        let part2 = try problem.solvePart2()
        XCTAssertEqual(part2, 1924)
    }

    func test_day4() throws {
        let problem = try AoC_2021_Day4(url(for: "2021_Day04"))
        let part1 = try problem.solvePart1()
        XCTAssertEqual(part1, 11536)
        print("Day4 / Part1 solution: \(part1)")
        let part2 = try problem.solvePart2()
        XCTAssertEqual(part2, 1284)
        print("Day4 / Part2 solution: \(part2)")
    }
}
