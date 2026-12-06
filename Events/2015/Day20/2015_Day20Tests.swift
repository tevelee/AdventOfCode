import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day20

extension Year2015 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day20 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("150")
            #expect(problem.solvePart1() == 8)
        }

        @Test
        func elevenPresentsPerElf() throws {
            let problem = try CurrentPuzzle("165")
            #expect(problem.solvePart2() == 8)
        }

        @Test
        func firstNineHouses() throws {
            let problem = try CurrentPuzzle("150")
            #expect((1...9).map { problem.presents(at: $0) } == [10, 30, 40, 70, 60, 120, 80, 150, 130])
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 776_160)
            #expect(problem.solvePart2() == 786_240)
        }
    }
}
