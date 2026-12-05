import Utils

public final class AoC_2015_Day17 {
    private let capacities: [Int]
    public init(_ input: Input) throws { capacities = try input.wholeInput.integers }

    private func combinations(filling liters: Int) -> [Int: Int] {
        var ways = [0: [0: 1]]
        for capacity in capacities {
            let previous = ways
            for (volume, counts) in previous where volume + capacity <= liters {
                for (containers, count) in counts {
                    ways[volume + capacity, default: [:]][containers + 1, default: 0] += count
                }
            }
        }
        return ways[liters, default: [:]]
    }

    public func solvePart1(liters: Int) -> Int { combinations(filling: liters).values.sum() }

    public func solvePart2(liters: Int) -> Int {
        combinations(filling: liters).min(by: \.key)?.value ?? 0
    }
}
