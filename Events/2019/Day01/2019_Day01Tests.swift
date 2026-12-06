import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day1

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day1 {
        @Test
        func part1_intro1() async throws {
            let problem = CurrentPuzzle("12")
            #expect(try await problem.solvePart1() == 2)
        }

        @Test
        func part1_intro2() async throws {
            let problem = CurrentPuzzle("1969")
            #expect(try await problem.solvePart1() == 654)
        }

        @Test
        func part2_intro1() async throws {
            let problem = CurrentPuzzle("1969")
            #expect(try await problem.solvePart2() == 966)
        }

        @Test
        func part2_intro2() async throws {
            let problem = CurrentPuzzle("100756")
            #expect(try await problem.solvePart2() == 50_346)
        }

        @Test
        func roundedMass() async throws {
            let problem = CurrentPuzzle("14")
            #expect(try await problem.solvePart1() == 2)
        }

        @Test
        func largeMass() async throws {
            let problem = CurrentPuzzle("100756")
            #expect(try await problem.solvePart1() == 33_583)
        }

        @Test
        func fuelNeedsNoMoreFuel() async throws {
            let problem = CurrentPuzzle("14")
            #expect(try await problem.solvePart2() == 2)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 3_372_756)
            #expect(try await problem.solvePart2() == 5_056_279)
        }
    }
}
