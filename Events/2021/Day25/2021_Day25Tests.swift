import AoC_2021
import XCTest

final class Day25: XCTestCase {
    func test_day25_intro() async throws {
        let problem = AoC_2021_Day25("""
        v...>>.vv>
        .vv>>.vv..
        >>.>v>...v
        >>v>>.>.v.
        v>v.vv.v..
        >.>>..v...
        .vv..>.>v.
        v.v..>>v.v
        ....v..v.>
        """)
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 58)
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 0)
    }

    func test_day25() async throws {
        let problem = try AoC_2021_Day25(url(for: "2021_Day25"))
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 321)
        print("Day21 / Part1 solution: \(part1)")
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 0)
        print("Day21 / Part2 solution: \(part2)")
    }
}
