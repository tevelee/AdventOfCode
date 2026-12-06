import AoC_2017
import Testing

private typealias CurrentPuzzle = AoC_2017_Day9

extension Year2017 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day9 {
        @Test
        func part1_intro1() async throws {
            let problem = CurrentPuzzle("{{{}}}")
            #expect(try await problem.solvePart1() == 6)
        }

        @Test
        func part1_intro2() async throws {
            let problem = CurrentPuzzle("{{<!!>},{<!!>},{<!!>},{<!!>}}")
            #expect(try await problem.solvePart1() == 9)
        }

        @Test
        func part2_intro1() async throws {
            let problem = CurrentPuzzle("<random characters>")
            #expect(try await problem.solvePart2() == 17)
        }

        @Test
        func part2_intro2() async throws {
            let problem = CurrentPuzzle("<{!>}>")
            #expect(try await problem.solvePart2() == 2)
        }

        @Test
        func emptyGroup() async throws {
            let problem = CurrentPuzzle("{}")
            #expect(try await problem.solvePart1() == 1)
        }

        @Test
        func siblingGroups() async throws {
            let problem = CurrentPuzzle("{{},{}}")
            #expect(try await problem.solvePart1() == 5)
        }

        @Test
        func unevenDepths() async throws {
            let problem = CurrentPuzzle("{{{},{},{{}}}}")
            #expect(try await problem.solvePart1() == 16)
        }

        @Test
        func bracesInsideGarbage() async throws {
            let problem = CurrentPuzzle("{<{},{},{{}}>}")
            #expect(try await problem.solvePart1() == 1)
        }

        @Test
        func fourGarbageSections() async throws {
            let problem = CurrentPuzzle("{<a>,<a>,<a>,<a>}")
            #expect(try await problem.solvePart1() == 1)
        }

        @Test
        func fourChildren() async throws {
            let problem = CurrentPuzzle("{{<a>},{<a>},{<a>},{<a>}}")
            #expect(try await problem.solvePart1() == 9)
        }

        @Test
        func cancelledTerminators() async throws {
            let problem = CurrentPuzzle("{{<!>},{<!>},{<!>},{<a>}}")
            #expect(try await problem.solvePart1() == 3)
        }

        @Test
        func twoLettersPerSection() async throws {
            let problem = CurrentPuzzle("{{<ab>},{<ab>},{<ab>},{<ab>}}")
            #expect(try await problem.solvePart1() == 9)
        }

        @Test
        func cancelledTerminatorsAfterLetters() async throws {
            let problem = CurrentPuzzle("{{<a!>},{<a!>},{<a!>},{<ab>}}")
            #expect(try await problem.solvePart1() == 3)
        }

        @Test
        func emptyGarbage() async throws {
            let problem = CurrentPuzzle("<>")
            #expect(try await problem.solvePart2() == 0)
        }

        @Test
        func extraOpeningDelimiters() async throws {
            let problem = CurrentPuzzle("<<<<>")
            #expect(try await problem.solvePart2() == 3)
        }

        @Test
        func cancelledBang() async throws {
            let problem = CurrentPuzzle("<!!>")
            #expect(try await problem.solvePart2() == 0)
        }

        @Test
        func cancelledBangAndDelimiter() async throws {
            let problem = CurrentPuzzle("<!!!>>")
            #expect(try await problem.solvePart2() == 0)
        }

        @Test
        func mixedGarbage() async throws {
            let problem = CurrentPuzzle(#"<{o"i!a,<{i<a>"#)
            #expect(try await problem.solvePart2() == 10)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 8337)
            #expect(try await problem.solvePart2() == 4330)
        }
    }
}
