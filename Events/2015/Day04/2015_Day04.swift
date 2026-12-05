import Utils

public final class AoC_2015_Day4 {
    private let secretKey: [UInt8]

    public init(_ input: Input) throws {
        secretKey = Array(try input.wholeInput.trimmingCharacters(in: .whitespacesAndNewlines).utf8)
    }

    public func solvePart1() -> Int { mine(requiringSixZeroes: false) }
    public func solvePart2() -> Int { mine(requiringSixZeroes: true) }

    private func mine(requiringSixZeroes: Bool) -> Int {
        var message = secretKey, digest = [UInt8](repeating: 0, count: 16)
        for nonce in 1... {
            message.append(contentsOf: String(nonce).utf8)
            PuzzleMD5.hash(message, into: &digest)
            if digest[0] == 0, digest[1] == 0, digest[2] < (requiringSixZeroes ? 1 : 16) { return nonce }
            message.removeLast(message.count - secretKey.count)
        }
        preconditionFailure("Exhausted nonces")
    }
}
