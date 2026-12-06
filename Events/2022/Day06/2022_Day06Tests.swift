import AoC_2022
import XCTest

final class Day6: XCTestCase {
    func test_day6_intro() throws {
        try XCTAssertEqual(AoC_2022_Day6("mjqjpqmgbljsphdztnvjfqwrcgsmlb").solvePart1(), 7)
        try XCTAssertEqual(AoC_2022_Day6("bvwbjplbgvbhsrlpgdmjqwftvncz").solvePart1(), 5)
        try XCTAssertEqual(AoC_2022_Day6("nppdvjthqldpwncqszvftbrmjlhg").solvePart1(), 6)
        try XCTAssertEqual(AoC_2022_Day6("nznrnfrfntjfmvfwmzdfjlvtqnbhcprsg").solvePart1(), 10)
        try XCTAssertEqual(AoC_2022_Day6("zcfzfwzzqfrljwzlrfnpqdbhtmscgvjw").solvePart1(), 11)

        try XCTAssertEqual(AoC_2022_Day6("mjqjpqmgbljsphdztnvjfqwrcgsmlb").solvePart2(), 19)
        try XCTAssertEqual(AoC_2022_Day6("bvwbjplbgvbhsrlpgdmjqwftvncz").solvePart2(), 23)
        try XCTAssertEqual(AoC_2022_Day6("nppdvjthqldpwncqszvftbrmjlhg").solvePart2(), 23)
        try XCTAssertEqual(AoC_2022_Day6("nznrnfrfntjfmvfwmzdfjlvtqnbhcprsg").solvePart2(), 29)
        try XCTAssertEqual(AoC_2022_Day6("zcfzfwzzqfrljwzlrfnpqdbhtmscgvjw").solvePart2(), 26)
    }

    func test_day6() throws {
        let problem = try AoC_2022_Day6(file("2022_Day06"))

        var answer = 1920
        var result = try problem.solvePart1()
        XCTAssertEqual(result, answer)
        print("Day6 / Part1 solution: \(answer)")

        answer = 2334
        result = try problem.solvePart2()
        XCTAssertEqual(result, answer)
        print("Day6 / Part2 solution: \(answer)")
    }
}
