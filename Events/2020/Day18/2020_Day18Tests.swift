import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day18

extension Year2020 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day18 {
        @Test
        func part1_intro1() async throws {
            let problem = CurrentPuzzle("1 + 2 * 3 + 4 * 5 + 6")
            #expect(try await problem.solvePart1() == 71)
        }

        @Test
        func part1_intro2() async throws {
            let problem = CurrentPuzzle("2 * 3 + (4 * 5)")
            #expect(try await problem.solvePart1() == 26)
        }

        @Test
        func part2_intro1() async throws {
            let problem = CurrentPuzzle("1 + 2 * 3 + 4 * 5 + 6")
            #expect(try await problem.solvePart2() == 231)
        }

        @Test
        func part2_intro2() async throws {
            let problem = CurrentPuzzle("2 * 3 + (4 * 5)")
            #expect(try await problem.solvePart2() == 46)
        }

        @Test
        func part1_nestedParentheses() async throws {
            let problem = CurrentPuzzle("1 + (2 * 3) + (4 * (5 + 6))")
            #expect(try await problem.solvePart1() == 51)
        }

        @Test
        func part2_nestedParentheses() async throws {
            let problem = CurrentPuzzle("1 + (2 * 3) + (4 * (5 + 6))")
            #expect(try await problem.solvePart2() == 51)
        }

        @Test
        func part1_innerProduct() async throws {
            let problem = CurrentPuzzle("5 + (8 * 3 + 9 + 3 * 4 * 3)")
            #expect(try await problem.solvePart1() == 437)
        }

        @Test
        func part2_innerProduct() async throws {
            let problem = CurrentPuzzle("5 + (8 * 3 + 9 + 3 * 4 * 3)")
            #expect(try await problem.solvePart2() == 1445)
        }

        @Test
        func part1_outerProduct() async throws {
            let problem = CurrentPuzzle("5 * 9 * (7 * 3 * 3 + 9 * 3 + (8 + 6 * 4))")
            #expect(try await problem.solvePart1() == 12_240)
        }

        @Test
        func part2_outerProduct() async throws {
            let problem = CurrentPuzzle("5 * 9 * (7 * 3 * 3 + 9 * 3 + (8 + 6 * 4))")
            #expect(try await problem.solvePart2() == 669_060)
        }

        @Test
        func part1_nestedSums() async throws {
            let problem = CurrentPuzzle("((2 + 4 * 9) * (6 + 9 * 8 + 6) + 6) + 2 + 4 * 2")
            #expect(try await problem.solvePart1() == 13_632)
        }

        @Test
        func part2_nestedSums() async throws {
            let problem = CurrentPuzzle("((2 + 4 * 9) * (6 + 9 * 8 + 6) + 6) + 2 + 4 * 2")
            #expect(try await problem.solvePart2() == 23_340)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 67_800_526_776_934)
            #expect(try await problem.solvePart2() == 340_789_638_435_483)
        }
    }
}
