import AoC_2022
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2022_Day11

private struct Day11 {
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

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 50_830)
        #expect(problem.solvePart2() == 14_399_640_002)
    }
}
