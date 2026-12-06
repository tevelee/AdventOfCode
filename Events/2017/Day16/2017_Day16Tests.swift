import AoC_2017
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2017_Day16

extension Year2017 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day16 {
        private let dance: Input = "s1,x3/4,pe/b"

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(dance)
            #expect(problem.solvePart1(programs: "abcde") == "baedc")
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(dance)
            #expect(problem.solvePart2(programs: "abcde", dances: 2) == "ceadb")
        }

        @Test
        func spinThree() throws {
            let problem = try CurrentPuzzle("s3")
            #expect(problem.solvePart1(programs: "abcde") == "cdeab")
        }

        @Test
        func spinDuringFirstDance() throws {
            let problem = try CurrentPuzzle("s1")
            #expect(problem.solvePart1(programs: "abcde") == "eabcd")
        }

        @Test
        func spinDuringSecondDance() throws {
            let problem = try CurrentPuzzle("s1")
            #expect(problem.solvePart1(programs: "baedc") == "cbaed")
        }

        @Test
        func exchangeDuringFirstDance() throws {
            let problem = try CurrentPuzzle("x3/4")
            #expect(problem.solvePart1(programs: "eabcd") == "eabdc")
        }

        @Test
        func exchangeDuringSecondDance() throws {
            let problem = try CurrentPuzzle("x3/4")
            #expect(problem.solvePart1(programs: "cbaed") == "cbade")
        }

        @Test
        func partnerDuringFirstDance() throws {
            let problem = try CurrentPuzzle("pe/b")
            #expect(problem.solvePart1(programs: "eabdc") == "baedc")
        }

        @Test
        func partnerDuringSecondDance() throws {
            let problem = try CurrentPuzzle("pe/b")
            #expect(problem.solvePart1(programs: "cbade") == "ceadb")
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(programs: "abcdefghijklmnop") == "ionlbkfeajgdmphc")
            #expect(problem.solvePart2(programs: "abcdefghijklmnop", dances: 1_000_000_000) == "fdnphiegakolcmjb")
        }
    }
}
