import Algorithms

public final class AoC_2022_Day1: Puzzle {
    private let calories: [Int]

    public init(_ input: Input) throws {
        calories = try input.wholeInput.paragraphs.map { $0.compactMap(Int.init).sum() }
    }

    public func solvePart1() -> Int {
        calories.max() ?? 0
    }

    public func solvePart2() -> Int {
        calories.max(count: 3)
            .sum()
    }
}
