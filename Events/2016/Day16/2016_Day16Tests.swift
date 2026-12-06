import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day16

extension Year2016 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day16 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("10000")
            #expect(problem.solvePart1(diskLength: 20) == "01100")
        }

        @Test
        func expandOne() throws {
            let problem = try CurrentPuzzle("1")
            #expect(problem.expanded() == "100")
        }

        @Test
        func expandZero() throws {
            let problem = try CurrentPuzzle("0")
            #expect(problem.expanded() == "001")
        }

        @Test
        func expandFiveOnes() throws {
            let problem = try CurrentPuzzle("11111")
            #expect(problem.expanded() == "11111000000")
        }

        @Test
        func expandMixedBits() throws {
            let problem = try CurrentPuzzle("111100001010")
            #expect(problem.expanded() == "1111000010100101011110000")
        }

        @Test
        func checksum() throws {
            let problem = try CurrentPuzzle("110010110100")
            #expect(problem.solvePart1(diskLength: 12) == "100")
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("10000")
            #expect(problem.solvePart2(diskLength: 20) == "01100")
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(diskLength: 272) == "10010101010011101")
            #expect(problem.solvePart2(diskLength: 35_651_584) == "01100111101101111")
        }
    }
}
