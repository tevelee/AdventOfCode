import AoC_2017
import Testing

private typealias CurrentPuzzle = AoC_2017_Day10

extension Year2017 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day10 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("3,4,1,5")
            #expect(problem.solvePart1(listSize: 5) == 12)
        }

        @Test
        func part2_intro1() throws {
            let problem = try CurrentPuzzle("")
            #expect(problem.solvePart2() == "a2582a3a0e66e6e86e3812dcb672a272")
        }

        @Test
        func part2_intro2() throws {
            let problem = try CurrentPuzzle("AoC 2017")
            #expect(problem.solvePart2() == "33efeb34ea91902bb2f59c9920caa6cd")
        }

        @Test
        func hashOfOneTwoThree() throws {
            let problem = try CurrentPuzzle("1,2,3")
            #expect(problem.solvePart2() == "3efbe78a8d82f29979031a4aa0b16a9d")
        }

        @Test
        func hashOfOneTwoFour() throws {
            let problem = try CurrentPuzzle("1,2,4")
            #expect(problem.solvePart2() == "63960835bcdc130f0b66d7ff4f6a5a8e")
        }

        @Test
        func fourTwists() throws {
            let problem = try CurrentPuzzle("3,4,1,5")
            #expect((1...4).map { problem.sparseHash(listSize: 5, twists: $0) } == [
                [2, 1, 0, 3, 4], [4, 3, 0, 1, 2], [4, 3, 0, 1, 2], [3, 4, 2, 1, 0],
            ])
        }

        @Test
        func asciiLengthsAndSuffix() throws {
            let problem = try CurrentPuzzle("1,2,3")
            #expect(problem.lengthsWithSuffix() == [49, 44, 50, 44, 51, 17, 31, 73, 47, 23])
        }

        @Test
        func denseHashBlock() throws {
            let problem = try CurrentPuzzle("")
            #expect(problem.denseHash([65, 27, 9, 1, 4, 3, 40, 50, 91, 7, 6, 0, 2, 5, 68, 22]) == [64])
        }

        @Test
        func hexPreservesLeadingZeroes() throws {
            let problem = try CurrentPuzzle("")
            #expect(problem.hexadecimal([64, 7, 255]) == "4007ff")
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(listSize: 256) == 3770)
            #expect(problem.solvePart2() == "a9d0e68649d0174c8756a59ba21d4dc6")
        }
    }
}
