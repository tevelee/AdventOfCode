import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day5

extension Year2020 {
    struct Day5 {
        @Test
        func part1_intro1() async throws {
            let problem = CurrentPuzzle("FBFBBFFRLR")
            let seat = try #require(try await problem.seats().first { _ in true })
            #expect(seat == (row: 44, column: 5))
            #expect(try await problem.solvePart1() == 357)
        }

        @Test
        func part1_intro2() async throws {
            let problem = CurrentPuzzle("BFFFBBFRRR")
            let seat = try #require(try await problem.seats().first { _ in true })
            #expect(seat == (row: 70, column: 7))
            #expect(try await problem.solvePart1() == 567)
        }

        @Test
        func part1_intro3() async throws {
            let problem = CurrentPuzzle("FFFBBBFRRR")
            let seat = try #require(try await problem.seats().first { _ in true })
            #expect(seat == (row: 14, column: 7))
            #expect(try await problem.solvePart1() == 119)
        }

        @Test
        func part1_intro4() async throws {
            let problem = CurrentPuzzle("BBFFBBFRLL")
            let seat = try #require(try await problem.seats().first { _ in true })
            #expect(seat == (row: 102, column: 4))
            #expect(try await problem.solvePart1() == 820)
        }

        @Test
        func missingSeatBetweenOccupiedNeighbors() async throws {
            let problem = CurrentPuzzle("""
            FBFBBFFRLL
            FBFBBFFRRL
            """)
            #expect(try await problem.solvePart2() == 357)
        }

        @Test
        func emptyRowsDoNotIdentifyTheMissingSeat() async throws {
            let problem = CurrentPuzzle("FFFFFFFLLL\nFFFFFFFRLL\nFFFFFFFRRL")
            #expect(try await problem.solvePart2() == 5)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 880)
            #expect(try await problem.solvePart2() == 731)
        }
    }
}
