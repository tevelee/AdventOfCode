import AoC_2022
import XCTest

final class Day21: XCTestCase {
    func test_day21_intro() throws {
        let problem = try AoC_2022_Day21("""
        root: pppw + sjmn
        dbpl: 5
        cczh: sllz + lgvd
        zczc: 2
        ptdq: humn - dvpt
        dvpt: 3
        lfqf: 4
        humn: 5
        ljgn: 2
        sjmn: drzm * dbpl
        sllz: 4
        pppw: cczh / lfqf
        lgvd: ljgn * ptdq
        drzm: hmdt - zczc
        hmdt: 32
        """)
        let part1 = problem.solvePart1()
        XCTAssertEqual(part1, 152)
        let part2 = problem.solvePart2()
        XCTAssertEqual(part2, 301)
    }

    func test_day21() throws {
        let problem = try AoC_2022_Day21(file("2022_Day21"))

        var answer = 158731561459602
        var result = problem.solvePart1()
        XCTAssertEqual(result, answer)
        print("Day21 / Part1 solution: \(answer)")

        answer = 3769668716709
        result = problem.solvePart2()
        XCTAssertEqual(result, answer)
        print("Day21 / Part2 solution: \(answer)")
    }
}
