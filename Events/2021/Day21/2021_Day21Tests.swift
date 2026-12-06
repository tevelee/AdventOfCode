import AoC_2021
import XCTest

final class Day21: XCTestCase {
    func test_day21_intro() async throws {
        let problem = AoC_2021_Day21("""
        Player 1 starting position: 4
        Player 2 starting position: 8
        """)
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 739785)
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 444356092776315)
    }

    func test_day21() async throws {
        let problem = try AoC_2021_Day21(url(for: "2021_Day21"))
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 925605)
        print("Day21 / Part1 solution: \(part1)")
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 486638407378784)
        print("Day21 / Part2 solution: \(part2)")
    }
}
