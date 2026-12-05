import Utils

public final class AoC_2017_Day13 {
    private struct Layer {
        let depth, range: Int
        var period: Int { 2 * (range - 1) }
        func catches(at delay: Int) -> Bool { range == 1 || (delay + depth).isMultiple(of: period) }
    }
    private let layers: [Layer]

    public init(_ input: Input) throws {
        layers = try input.wholeInput.lines.map { line in
            let (depth, range) = try line.integers.elements()
            return Layer(depth: depth, range: range)
        }
    }

    public func solvePart1() -> Int {
        layers.filter { $0.catches(at: 0) }.sum { $0.depth * $0.range }
    }

    public func solvePart2() -> Int {
        guard layers.allSatisfy({ $0.range > 1 }) else { return 0 }
        let batchSize = 65_536
        for start in stride(from: 0, to: Int.max, by: batchSize) {
            var safe = Array(repeating: true, count: batchSize)
            for layer in layers {
                let first = nonNegativeModulo(of: -start - layer.depth, by: layer.period)
                for offset in stride(from: first, to: batchSize, by: layer.period) {
                    safe[offset] = false
                }
            }
            if let delay = safe.firstIndex(of: true) { return start + delay }
        }
        return 0
    }
}
