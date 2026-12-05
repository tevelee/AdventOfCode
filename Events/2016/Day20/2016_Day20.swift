import Utils

public final class AoC_2016_Day20 {
    private var blocked = RangeSet<Int>()
    public init(_ input: Input) throws {
        for line in try input.wholeInput.lines {
            let (low, high) = try line.split(separator: "-").elements()
            guard let low = Int(low), let high = Int(high), low >= 0, low <= high, high <= 4_294_967_295 else {
                throw ParseError(line)
            }
            blocked.insert(contentsOf: low..<high + 1)
        }
    }

    private func allowed(through maximumAddress: Int) -> RangeSet<Int> {
        guard maximumAddress >= 0 else { return RangeSet() }
        return RangeSet(0..<min(maximumAddress, 4_294_967_295) + 1).subtracting(blocked)
    }

    public func solvePart1() -> Int { allowed(through: 4_294_967_295).ranges.first?.lowerBound ?? 0 }
    public func solvePart2(maximumAddress: Int) -> Int { allowed(through: maximumAddress).ranges.sum(of: \.count) }
}
