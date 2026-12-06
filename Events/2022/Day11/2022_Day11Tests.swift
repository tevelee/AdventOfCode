import AoC_2022
import Testing

private typealias CurrentPuzzle = AoC_2022_Day11

extension Year2022 {
    struct Day11 {
        private let example: Input = """
        Monkey 0:
          Starting items: 79, 98
          Operation: new = old * 19
          Test: divisible by 23
            If true: throw to monkey 2
            If false: throw to monkey 3

        Monkey 1:
          Starting items: 54, 65, 75, 74
          Operation: new = old + 6
          Test: divisible by 19
            If true: throw to monkey 2
            If false: throw to monkey 0

        Monkey 2:
          Starting items: 79, 60, 97
          Operation: new = old * old
          Test: divisible by 13
            If true: throw to monkey 1
            If false: throw to monkey 3

        Monkey 3:
          Starting items: 74
          Operation: new = old + 3
          Test: divisible by 17
            If true: throw to monkey 0
            If false: throw to monkey 1
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 10_605)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 2_713_310_158)
        }

        @Test
        func reliefPreservesWorryForLaterDivision() throws {
            let notes: Input = """
            Monkey 0:
              Starting items: 30
              Operation: new = old + 0
              Test: divisible by 2
                If true: throw to monkey 1
                If false: throw to monkey 2

            Monkey 1:
              Starting items: 1
              Operation: new = old + 0
              Test: divisible by 2
                If true: throw to monkey 0
                If false: throw to monkey 0

            Monkey 2:
              Starting items: 1
              Operation: new = old + 0
              Test: divisible by 2
                If true: throw to monkey 1
                If false: throw to monkey 1
            """
            let problem = try CurrentPuzzle(notes)
            #expect(problem.solvePart1() == 3_248)
        }

        @Test
        func monkeyInspectsItemThrownBackToItself() throws {
            let notes: Input = """
            Monkey 1:
              Starting items:
              Operation: new = old + 0
              Test: divisible by 2
                If true: throw to monkey 0
                If false: throw to monkey 0

            Monkey 0:
              Starting items: 5
              Operation: new = old + 0
              Test: divisible by 2
                If true: throw to monkey 1
                If false: throw to monkey 0
            """
            let problem = try CurrentPuzzle(notes)
            #expect(problem.solvePart1() == 420)
        }

        @Test
        func repeatedSquaringPreservesReliefAcrossRounds() throws {
            let problem = try CurrentPuzzle("""
            Monkey 0:
              Starting items: 18
              Operation: new = old * old
              Test: divisible by 2
                If true: throw to monkey 1
                If false: throw to monkey 1

            Monkey 1:
              Starting items: 3
              Operation: new = old + 0
              Test: divisible by 3
                If true: throw to monkey 0
                If false: throw to monkey 0
            """)
            #expect(problem.solvePart1() == 39 * 40)
        }

        @Test
        func largeInspectionRoutesByItsRelievedValue() throws {
            let problem = try CurrentPuzzle("""
            Monkey 0:
              Starting items: 9223372036854775807
              Operation: new = old * 4
              Test: divisible by 3
                If true: throw to monkey 1
                If false: throw to monkey 2

            Monkey 1:
              Starting items:
              Operation: new = old + 0
              Test: divisible by 1
                If true: throw to monkey 0
                If false: throw to monkey 0

            Monkey 2:
              Starting items:
              Operation: new = old + 0
              Test: divisible by 1
                If true: throw to monkey 0
                If false: throw to monkey 0
            """)
            #expect(problem.solvePart1() == 20 * 13)
            #expect(problem.solvePart2() == 10_000 * 10_000)
        }

        @Test
        func selfThrowsCanRequireExtraReliefDivisions() throws {
            let problem = try CurrentPuzzle("""
            Monkey 0:
              Starting items: 8589934592
              Operation: new = old * old
              Test: divisible by 1
                If true: throw to monkey 1
                If false: throw to monkey 1

            Monkey 1:
              Starting items:
              Operation: new = old + 0
              Test: divisible by 9223372036854775807
                If true: throw to monkey 0
                If false: throw to monkey 1
            """)
            // Monkey 1 inspects the item 41 times on the first turn before its worry reaches zero.
            #expect(problem.solvePart1() == 20 * (41 + 19))
        }

        @Test(arguments: [("Starting items: ", "79"), ("old * ", "19")])
        func rejectsUnrepresentableWorryLiterals(prefix: String, number: String) throws {
            let oversized = String(UInt.max) + "0"
            let text = try example.wholeInput.replacingOccurrences(of: prefix + number, with: prefix + oversized)
            #expect(throws: ParseError.self) { try CurrentPuzzle(.text(text)) }
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 50_830)
            #expect(problem.solvePart2() == 14_399_640_002)
        }
    }
}
