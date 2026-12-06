import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day21

extension Year2016 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day21 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("""
            swap position 4 with position 0
            swap letter d with letter b
            reverse positions 0 through 4
            rotate left 1 step
            move position 1 to position 4
            move position 3 to position 0
            rotate based on position of letter b
            rotate based on position of letter d
            """)
            #expect(problem.solvePart1(password: "abcde") == "decab")
        }

        @Test
        func part2_undoSwap() throws {
            let problem = try CurrentPuzzle("swap position 4 with position 0")
            #expect(problem.solvePart2(scrambled: "ebcda") == "abcde")
        }

        @Test
        func rotateRight() throws {
            let problem = try CurrentPuzzle("rotate right 1 step")
            #expect(problem.solvePart1(password: "abcd") == "dabc")
        }

        @Test
        func swapPositions() throws {
            let problem = try CurrentPuzzle("swap position 4 with position 0")
            #expect(problem.solvePart1(password: "abcde") == "ebcda")
        }

        @Test
        func swapLetters() throws {
            let problem = try CurrentPuzzle("swap letter d with letter b")
            #expect(problem.solvePart1(password: "ebcda") == "edcba")
        }

        @Test
        func reverse() throws {
            let problem = try CurrentPuzzle("reverse positions 0 through 4")
            #expect(problem.solvePart1(password: "edcba") == "abcde")
        }

        @Test
        func rotateLeft() throws {
            let problem = try CurrentPuzzle("rotate left 1 step")
            #expect(problem.solvePart1(password: "abcde") == "bcdea")
        }

        @Test
        func moveToEnd() throws {
            let problem = try CurrentPuzzle("move position 1 to position 4")
            #expect(problem.solvePart1(password: "bcdea") == "bdeac")
        }

        @Test
        func moveToFront() throws {
            let problem = try CurrentPuzzle("move position 3 to position 0")
            #expect(problem.solvePart1(password: "bdeac") == "abdec")
        }

        @Test
        func rotateBasedOnB() throws {
            let problem = try CurrentPuzzle("rotate based on position of letter b")
            #expect(problem.solvePart1(password: "abdec") == "ecabd")
        }

        @Test
        func rotateBasedOnD() throws {
            let problem = try CurrentPuzzle("rotate based on position of letter d")
            #expect(problem.solvePart1(password: "ecabd") == "decab")
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(password: "abcdefgh") == "cbeghdaf")
            #expect(problem.solvePart2(scrambled: "fbgdceah") == "bacdefgh")
        }
    }
}
