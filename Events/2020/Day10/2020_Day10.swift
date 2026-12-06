import Algorithms
import Graphs

public final class AoC_2020_Day10: Puzzle {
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
        let arrangements = DictionaryPropertyMap(defaultValue: 0).tabulating(chain) { joltage, waysTo in
            joltage == 0 ? 1 : (joltage - 3..<joltage).sum(of: waysTo)
        }
        return arrangements[chain.last!]
    }
}
