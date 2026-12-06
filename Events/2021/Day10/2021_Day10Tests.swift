import AoC_2021
import XCTest

final class Day10: XCTestCase {
    func test_day10_intro() async throws {
        let problem = AoC_2021_Day10("""
        [({(<(())[]>[[{[]{<()<>>
        [(()[<>])]({[<{<<[]>>(
        {([(<{}[<>[]}>{[]{[(<()>
        (((({<>}<{<{<>}{[]{[]{}
        [[<[([]))<([[{}[[()]]]
        [{[{({}]{}}([{[{{{}}([]
        {<[[]]>}<{[{[{[]{()[[[]
        [<(<(<(<{}))><([]([]()
        <{([([[(<>()){}]>(<<{{
        <{([{{}}[<[[[<>{}]]]>[]]
        """)
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 26397)
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 288957)
    }

    func test_day10() async throws {
        let problem = try AoC_2021_Day10(url(for: "2021_Day10"))
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 268845)
        print("Day10 / Part1 solution: \(part1)")
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 4038824534)
        print("Day10 / Part2 solution: \(part2)")
    }
}
