import AoC_2022
import XCTest

final class Day11: XCTestCase {
    func test_day11_intro() throws {
        let problem = AoC_2022_Day11("""
        Monkey 0:
          Starting items: 79, 98
          Operation: new = old * 19
          Test: divisible by 23
            If true: throw to monkey 2
            If false: throw to monkey 3

        Monkey 1:
          Starting items: 54, 65, 75, 74
          Operation: new = old + 6
          Test: divisible by 19
            If true: throw to monkey 2
            If false: throw to monkey 0

        Monkey 2:
          Starting items: 79, 60, 97
          Operation: new = old * old
          Test: divisible by 13
            If true: throw to monkey 1
            If false: throw to monkey 3

        Monkey 3:
          Starting items: 74
          Operation: new = old + 3
          Test: divisible by 17
            If true: throw to monkey 0
            If false: throw to monkey 1
        """)
        let part1 = try problem.solvePart1()
        XCTAssertEqual(part1, 10605)
        let part2 = try problem.solvePart2()
        XCTAssertEqual(part2, 2713310158)
    }

    func test_day11() throws {
        let problem = try AoC_2022_Day11(file("2022_Day11"))

        var answer = 50830
        var result = try problem.solvePart1()
        XCTAssertEqual(result, answer)
        print("Day11 / Part1 solution: \(answer)")

        answer = 14399640002
        result = try problem.solvePart2()
        XCTAssertEqual(result, answer)
        print("Day11 / Part2 solution: \(answer)")
    }
}
