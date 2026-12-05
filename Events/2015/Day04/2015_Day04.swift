import Utils

public final class AoC_2015_Day4 {
    private let secretKey: [UInt8]

    public init(_ input: Input) throws {
        secretKey = Array(try input.wholeInput.trimmingCharacters(in: .whitespacesAndNewlines).utf8)
    }

    public func solvePart1() -> Int { mine(requiringSixZeroes: false) }
    public func solvePart2() -> Int { mine(requiringSixZeroes: true) }

    private func mine(requiringSixZeroes: Bool) -> Int {
        let batchSize = 262_144
        for start in stride(from: 1, to: Int.max - batchSize, by: batchSize) {
            let hits = PuzzleMD5.leadingZeroHits(prefix: secretKey, in: start..<start + batchSize)
            if let coin = hits.first(where: { !requiringSixZeroes || $0.sixth == 0 }) { return coin.index }
        }
        preconditionFailure("Exhausted nonces")
    }
}
