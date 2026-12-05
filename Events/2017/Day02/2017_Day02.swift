import Algorithms
import Utils

public final class AoC_2017_Day2 {
    private let input: Input

    public init(_ input: Input) { self.input = input }

    public func solvePart1() async throws -> Int {
        try await input.lines.sum { row in
            guard let bounds = row.integers.minAndMax() else { return 0 }
            return bounds.max - bounds.min
        }
    }

    public func solvePart2() async throws -> Int {
        try await input.lines.sum { row in
            for (a, b) in row.integers.allPairs() {
                let smaller = min(a, b), larger = max(a, b)
                if smaller != 0, larger.isMultiple(of: smaller) { return larger / smaller }
            }
            return 0
        }
    }
}
