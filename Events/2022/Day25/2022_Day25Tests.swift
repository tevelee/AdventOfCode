import AoC_2022
import XCTest

final class Day25: XCTestCase {
    func test_day25_intro() async throws {
        let problem = try AoC_2022_Day25("""
        1=-0-2
        12111
        2=0=
        21
        2=01
        111
        20012
        112
        1=-1=
        1-12
        12
        1=
        122
        """)
        let part1 = try await problem.solve()
        XCTAssertEqual(part1, "2=-1=0")
    }

    func test_day25() async throws {
        let problem = try AoC_2022_Day25(file("2022_Day25"))

        let answer = "2-=2-0=-0-=0200=--21"
        let result = try await problem.solve()
        XCTAssertEqual(result, answer)
        print("Day25 solution: \(answer)")
    }
}
