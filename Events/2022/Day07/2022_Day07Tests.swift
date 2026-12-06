import AoC_2022
import XCTest

final class Day7: XCTestCase {
    func test_day7_intro() throws {
        let problem = AoC_2022_Day7("""
        $ cd /
        $ ls
        dir a
        14848514 b.txt
        8504156 c.dat
        dir d
        $ cd a
        $ ls
        dir e
        29116 f
        2557 g
        62596 h.lst
        $ cd e
        $ ls
        584 i
        $ cd ..
        $ cd ..
        $ cd d
        $ ls
        4060174 j
        8033020 d.log
        5626152 d.ext
        7214296 k
        """)
        let part1 = try problem.solvePart1()
        XCTAssertEqual(part1, 95437)
        let part2 = try problem.solvePart2()
        XCTAssertEqual(part2, 24933642)
    }

    func test_day7() throws {
        let problem = try AoC_2022_Day7(file("2022_Day07"))

        var answer = 1334506
        var result = try problem.solvePart1()
        XCTAssertEqual(result, answer)
        print("Day7 / Part1 solution: \(answer)")

        answer = 7421137
        result = try problem.solvePart2()
        XCTAssertEqual(result, answer)
        print("Day7 / Part2 solution: \(answer)")
    }
}
