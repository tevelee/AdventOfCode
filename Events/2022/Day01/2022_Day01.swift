import Algorithms

public final class AoC_2022_Day1: Puzzle {
    private let caloriesPerElf: [Int]

    public init(_ input: Input) throws {
        caloriesPerElf = try input.wholeInput.paragraphs.map { $0.compactMap(Int.init).sum() }
    }

    public func solvePart1() -> Int {
        caloriesPerElf.max() ?? 0
    }

    public func solvePart2() -> Int {
        caloriesPerElf.max(count: 3).sum()
    }
}
