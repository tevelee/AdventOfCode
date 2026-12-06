import AoC_2021
import Testing

private typealias CurrentPuzzle = AoC_2021_Day23

extension Year2021 {
    struct Day23 {
        private let example: Input = """
        #############
        #...........#
        ###B#C#B#D###
          #A#D#C#A#
          #########
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 12_521)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 44_169)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 19_160)
            #expect(problem.solvePart2() == 47_232)
        }
    }
}
