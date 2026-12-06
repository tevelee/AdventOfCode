import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day15

extension Year2020 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day15 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("0,3,6")
            #expect(problem.solvePart1(turn: 2020) == 436)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("0,3,6")
            #expect(problem.solvePart2() == 175_594)
        }

        @Test
        func firstTenTurns() throws {
            let problem = try CurrentPuzzle("0,3,6")
            #expect((1...10).map { problem.solvePart1(turn: $0) } == [0, 3, 6, 0, 3, 3, 1, 0, 4, 0])
        }

        @Test
        func part1_oneThreeTwo() throws {
            let problem = try CurrentPuzzle("1,3,2")
            #expect(problem.solvePart1(turn: 2020) == 1)
        }

        @Test
        func part2_oneThreeTwo() throws {
            let problem = try CurrentPuzzle("1,3,2")
            #expect(problem.solvePart2() == 2578)
        }

        @Test
        func part1_twoOneThree() throws {
            let problem = try CurrentPuzzle("2,1,3")
            #expect(problem.solvePart1(turn: 2020) == 10)
        }

        @Test
        func part2_twoOneThree() throws {
            let problem = try CurrentPuzzle("2,1,3")
            #expect(problem.solvePart2() == 3_544_142)
        }

        @Test
        func part1_oneTwoThree() throws {
            let problem = try CurrentPuzzle("1,2,3")
            #expect(problem.solvePart1(turn: 2020) == 27)
        }

        @Test
        func part2_oneTwoThree() throws {
            let problem = try CurrentPuzzle("1,2,3")
            #expect(problem.solvePart2() == 261_214)
        }

        @Test
        func part1_twoThreeOne() throws {
            let problem = try CurrentPuzzle("2,3,1")
            #expect(problem.solvePart1(turn: 2020) == 78)
        }

        @Test
        func part2_twoThreeOne() throws {
            let problem = try CurrentPuzzle("2,3,1")
            #expect(problem.solvePart2() == 6_895_259)
        }

        @Test
        func part1_threeTwoOne() throws {
            let problem = try CurrentPuzzle("3,2,1")
            #expect(problem.solvePart1(turn: 2020) == 438)
        }

        @Test
        func part2_threeTwoOne() throws {
            let problem = try CurrentPuzzle("3,2,1")
            #expect(problem.solvePart2() == 18)
        }

        @Test
        func part1_threeOneTwo() throws {
            let problem = try CurrentPuzzle("3,1,2")
            #expect(problem.solvePart1(turn: 2020) == 1836)
        }

        @Test
        func part2_threeOneTwo() throws {
            let problem = try CurrentPuzzle("3,1,2")
            #expect(problem.solvePart2() == 362)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(turn: 2020) == 1280)
            #expect(problem.solvePart2() == 651_639)
        }
    }
}
