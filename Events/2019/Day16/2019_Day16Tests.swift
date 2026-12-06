import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day16

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day16 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("80871224585914546619083218645595")
            #expect(problem.solvePart1(phases: 100) == "24176176")
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("03036732577212944063491565474664")
            #expect(problem.solvePart2() == "84462026")
        }

        @Test
        func firstFourPhases() throws {
            let problem = try CurrentPuzzle("12345678")
            #expect((1...4).map { problem.solvePart1(phases: $0) } == ["48226158", "34040438", "03415518", "01029498"])
        }

        @Test
        func secondSignal() throws {
            let problem = try CurrentPuzzle("19617804207202209144916044189917")
            #expect(problem.solvePart1(phases: 100) == "73745418")
        }

        @Test
        func thirdSignal() throws {
            let problem = try CurrentPuzzle("69317163492948606335995924319873")
            #expect(problem.solvePart1(phases: 100) == "52432133")
        }

        @Test
        func secondRepeatedSignal() throws {
            let problem = try CurrentPuzzle("02935109699940807407585447034323")
            #expect(problem.solvePart2() == "78725270")
        }

        @Test
        func thirdRepeatedSignal() throws {
            let problem = try CurrentPuzzle("03081770884921959731165446850517")
            #expect(problem.solvePart2() == "53553731")
        }

        @Test
        func skipsDigitsBeforeMessage() throws {
            let problem = try CurrentPuzzle("98765432109876543210")
            #expect(problem.message(at: 7) == "21098765")
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(phases: 100) == "70856418")
            #expect(problem.solvePart2() == "87766336")
        }
    }
}
