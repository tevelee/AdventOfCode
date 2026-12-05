import Utils

public final class AoC_2024_Day11 {
    private let stones: [Int]

    public init(_ input: Input) throws {
        stones = try input.wholeInput.integers
    }

    public func solve(times blinks: Int) -> Int {
        var population = stones.reduce(into: [Int: Int]()) { $0[$1, default: 0] += 1 }
        var blinkResults: [Int: [Int]] = [:]

        for _ in 0..<blinks {
            var next: [Int: Int] = [:]
            for (stone, count) in population {
                let engravings = blinkResults[stone] ?? Self.blink(stone)
                blinkResults[stone] = engravings
                for engraving in engravings {
                    next[engraving, default: 0] += count
                }
            }
            population = next
        }
        return population.values.sum()
    }

    private static func blink(_ stone: Int) -> [Int] {
        if stone == 0 { return [1] }
        let engraving = String(stone)
        let digits = engraving.utf8.count
        if digits.isMultiple(of: 2) {
            let half = digits / 2
            return [Int(engraving.prefix(half))!, Int(engraving.suffix(half))!]
        }
        return [stone * 2024]
    }
}
