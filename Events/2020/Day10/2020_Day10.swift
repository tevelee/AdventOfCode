import Algorithms

public final class AoC_2020_Day10 {
    private let chain: [Int]

    public init(_ input: Input) throws {
        let adapters = try input.wholeInput.integers.sorted()
        chain = [0] + adapters + [(adapters.last ?? 0) + 3]
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public func solvePart1() -> Int {
        let gaps = chain.adjacentPairs().map { $1 - $0 }.frequencies()
        return gaps[1, default: 0] * gaps[3, default: 0]
    }

    public func solvePart2() -> Int {
        var arrangements = [0: 1]
        for rating in chain.dropFirst() {
            arrangements[rating] = (1...3).sum { arrangements[rating - $0, default: 0] }
        }
        return arrangements[chain.last!, default: 0]
    }
}
