import AoC_2022
import Testing

private typealias CurrentPuzzle = AoC_2022_Day21

extension Year2022 {
    struct Day21 {
        private let example: Input = """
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
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 152)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 301)
        }

        @Test(arguments: [("-", 13, 5, 8), ("/", 18, 3, 6)])
        func solvesForRightOperand(operation: String, left: Int, target: Int, human: Int) throws {
            let input = """
            root: target + branch
            target: \(target)
            branch: left \(operation) humn
            left: \(left)
            humn: 2
            """
            let problem = try CurrentPuzzle(.text(input))
            #expect(problem.solvePart2() == human)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 158_731_561_459_602)
            #expect(problem.solvePart2() == 3_769_668_716_709)
        }
    }
}
