import Utils

public final class AoC_2026_Day1: Puzzle {
    private let ids: [Int]
    private lazy var frequencies = ids.frequencies()

    public init(_ input: Input) throws {
        ids = try input.wholeInput.integers
    }

    public func solvePart1() -> Int {
        let mostCommon = frequencies.max(count: 3) { $0.value < $1.value }
        return mostCommon.product(of: \.key)
    }

    public func solvePart2() -> Int {
        let leastCommon = frequencies.max(count: 3) { $0.value > $1.value }
        return leastCommon.product(of: \.key)
    }
}
