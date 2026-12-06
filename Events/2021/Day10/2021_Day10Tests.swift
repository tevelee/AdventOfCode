import AoC_2021
import Testing

private typealias CurrentPuzzle = AoC_2021_Day10

extension Year2021 {
    struct Day10 {
        private let example: Input = """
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
        """

        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart1() == 26_397)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart2() == 288_957)
        }

        @Test
        func unexpectedClosingBracketEndsTheLine() async throws {
            let problem = CurrentPuzzle("]>")
            #expect(try await problem.solvePart1() == 57)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 268_845)
            #expect(try await problem.solvePart2() == 4_038_824_534)
        }
    }
}
