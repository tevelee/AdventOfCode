import AoC_2021
import XCTest

final class Day18: XCTestCase {
    func test_day18_intro() async throws {
        let problem = AoC_2021_Day18("""
        [[[0,[5,8]],[[1,7],[9,6]]],[[4,[1,2]],[[1,4],2]]]
        [[[5,[2,8]],4],[5,[[9,9],0]]]
        [6,[[[6,2],[5,6]],[[7,6],[4,7]]]]
        [[[6,[0,7]],[0,9]],[4,[9,[9,0]]]]
        [[[7,[6,4]],[3,[1,3]]],[[[5,5],1],9]]
        [[6,[[7,3],[3,2]]],[[[3,8],[5,7]],4]]
        [[[[5,4],[7,7]],8],[[8,3],8]]
        [[9,3],[[9,9],[6,[4,9]]]]
        [[2,[[7,7],7]],[[5,8],[[9,3],[0,2]]]]
        [[[[5,2],5],[8,[3,7]]],[[5,[7,5]],[4,4]]]
        """)
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 4140)
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 3993)
    }

    func test_day18() async throws {
        let problem = try AoC_2021_Day18(url(for: "2021_Day18"))
        let part1 = try await problem.solvePart1()
        XCTAssertEqual(part1, 4641)
        print("Day18 / Part1 solution: \(part1)")
        let part2 = try await problem.solvePart2()
        XCTAssertEqual(part2, 4624)
        print("Day18 / Part2 solution: \(part2)")
    }
}
