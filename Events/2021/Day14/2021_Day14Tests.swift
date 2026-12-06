import AoC_2021
import XCTest

final class Day14: XCTestCase {
    func test_day14_intro() {
        let problem = AoC_2021_Day14("""
        NNCB

        CH -> B
        HH -> N
        CB -> H
        NH -> C
        HB -> C
        HC -> B
        HN -> C
        NN -> C
        BH -> H
        NC -> B
        NB -> B
        BN -> B
        BB -> N
        BC -> B
        CC -> N
        CN -> C
        """)
        XCTAssertEqual(problem.solvePart1(), 1588)
        XCTAssertEqual(problem.solvePart2(), 2188189693529)
    }

    func test_day14() throws {
        let problem = try AoC_2021_Day14(url(for: "2021_Day14"))
        let part1 = problem.solvePart1()
        XCTAssertEqual(part1, 4517)
        print("Day14 / Part1 solution: \(part1)")
        let part2 = problem.solvePart2()
        XCTAssertEqual(part2, 4704817645083)
        print("Day14 / Part2 solution: \(part2)")
    }
}
