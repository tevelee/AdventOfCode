import AoC_2021
import Testing

private typealias CurrentPuzzle = AoC_2021_Day21

extension Year2021 {
    struct Day21 {
        private let example: Input = """
        Player 1 starting position: 4
        Player 2 starting position: 8
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 739_785)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 444_356_092_776_315)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 925_605)
            #expect(problem.solvePart2() == 486_638_407_378_784)
        }
    }
}
