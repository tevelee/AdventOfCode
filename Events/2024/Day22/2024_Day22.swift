import Utils

public final class AoC_2024_Day22: Puzzle {
    private let buyers: AnyAsyncSequence<Int>

    public init(_ input: Input) {
        buyers = input.lines.compactMap(Int.init).eraseToAnyAsyncSequence()
    }

    public func solvePart1() async throws -> Int {
        try await buyers.sum { initialSecret in
            var secret = initialSecret
            for _ in 1...2000 { secret = nextSecret(after: secret) }
            return secret
        }
    }

    public func solvePart2() async throws -> Int {
        var bananas = Array(repeating: 0, count: PriceChanges.sequenceCount)
        var lastBuyer = Array(repeating: 0, count: PriceChanges.sequenceCount)
        var buyer = 0
        for try await initialSecret in buyers {
            buyer += 1
            var secret = initialSecret
            var price = secret % 10
            var changes = PriceChanges()
            for step in 1...2000 {
                secret = nextSecret(after: secret)
                let nextPrice = secret % 10
                changes.append(nextPrice - price)
                price = nextPrice
                if step >= 4, lastBuyer[changes.index] != buyer {
                    bananas[changes.index] += price
                    lastBuyer[changes.index] = buyer
                }
            }
        }
        return bananas.max() ?? 0
    }

    private func nextSecret(after initialSecret: Int) -> Int {
        var secret = initialSecret
        func mixAndPrune(_ value: Int) {
            secret = (secret ^ value) % 16_777_216
        }
        mixAndPrune(secret * 64)
        mixAndPrune(secret / 32)
        mixAndPrune(secret * 2048)
        return secret
    }
}

// A price change lies in -9...9. Four base-19 digits identify the sequence
// and let every buyer share the same table of banana totals.
private struct PriceChanges {
    private static let choices = 19
    private static let lastThree = choices * choices * choices
    static let sequenceCount = lastThree * choices
    private(set) var index = 0

    mutating func append(_ change: Int) {
        index = (index % Self.lastThree) * Self.choices + (change + 9)
    }
}
