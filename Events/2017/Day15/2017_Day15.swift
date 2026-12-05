import Utils

public final class AoC_2017_Day15 {
    private let seeds: (Int, Int)

    public init(_ input: Input) throws { seeds = try input.wholeInput.integers.elements() }

    public func solvePart1(pairs: Int) -> Int { matches(pairs: pairs, multiples: (1, 1)) }
    public func solvePart2(pairs: Int) -> Int { matches(pairs: pairs, multiples: (4, 8)) }

    private func matches(pairs: Int, multiples: (Int, Int)) -> Int {
        var a = Generator(value: seeds.0, factor: 16_807, multiple: multiples.0)
        var b = Generator(value: seeds.1, factor: 48_271, multiple: multiples.1)
        return (0..<pairs).count { _ in UInt16(truncatingIfNeeded: a.next()) == UInt16(truncatingIfNeeded: b.next()) }
    }
}

private struct Generator {
    var value: Int
    let factor, multiple: Int

    mutating func next() -> Int {
        repeat { value = value * factor % 2_147_483_647 } while !value.isMultiple(of: multiple)
        return value
    }
}
