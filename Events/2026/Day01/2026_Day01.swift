import Utils

public final class AoC_2026_Day1: Puzzle {
    private let ids: [Int]

    public init(_ input: Input) throws {
        ids = try input.wholeInput.integers
    }

    public func solvePart1() -> Int {
        productOfTop3(by: <)
    }

    public func solvePart2() -> Int {
        productOfTop3(by: >)
    }
    
    private lazy var frequencies = ids.grouped(by: \.self).mapValues(\.count)
    private func productOfTop3(by order: (Int, Int) -> Bool) -> Int {
        frequencies.max(count: 3) { order($0.value, $1.value) }.product(of: \.key)
    }
}
