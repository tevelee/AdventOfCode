import Algorithms
import Utils

public final class AoC_2015_Day24 {
    private let weights: [Int]
    public init(_ input: Input) throws { weights = try input.wholeInput.integers.sorted(by: >) }

    private func entanglement(groups: Int) -> Int {
        let target = weights.sum() / groups
        guard target > 0, weights.sum() == groups * target else { return 0 }

        func canBalance(_ remaining: [Int]) -> Bool {
            var loads = Array(repeating: 0, count: groups - 1)
            func place(_ index: Int) -> Bool {
                guard index < remaining.count else { return true }
                let weight = remaining[index]
                var tried: Set<Int> = []
                for group in loads.indices where loads[group] + weight <= target && tried.insert(loads[group]).inserted {
                    loads[group] += weight
                    if place(index + 1) { return true }
                    loads[group] -= weight
                }
                return false
            }
            return place(0)
        }

        for size in 1...weights.count {
            let candidates = weights.indices.combinations(ofCount: size)
                .filter { $0.sum { weights[$0] } == target }
                .map { indices in (indices, indices.product { weights[$0] }) }
                .sorted { $0.1 < $1.1 }
            for (indices, product) in candidates {
                let firstGroup = Set(indices)
                if canBalance(weights.indices.filter { !firstGroup.contains($0) }.map { weights[$0] }) { return product }
            }
        }
        return 0
    }

    public func solvePart1() -> Int { entanglement(groups: 3) }
    public func solvePart2() -> Int { entanglement(groups: 4) }
}
