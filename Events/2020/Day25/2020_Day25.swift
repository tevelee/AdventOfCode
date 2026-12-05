import Utils

public final class AoC_2020_Day25 {
    private let card, door: Int
    private let modulus = 20_201_227
    private let subject = 7

    public init(_ input: Input) throws {
        (card, door) = try input.wholeInput.integers.elements()
    }

    private func transform(_ subject: Int, loops: Int) -> Int {
        var power = subject, exponent = loops, value = 1
        while exponent > 0 {
            if !exponent.isMultiple(of: 2) { value = value * power % modulus }
            power = power * power % modulus
            exponent /= 2
        }
        return value
    }

    // Baby-step giant-step: match a small forward power against a block of powers counted backwards.
    private lazy var blockSize = Int(Double(modulus).squareRoot()) + 1
    private lazy var smallPowers: [Int: Int] = {
        var powers: [Int: Int] = [:]
        var key = 1
        for exponent in 0..<blockSize {
            if powers[key] == nil { powers[key] = exponent }
            key = key * subject % modulus
        }
        return powers
    }()

    private func loopSize(for publicKey: Int) -> Int {
        let inverseBlock = transform(subject, loops: modulus - 1 - blockSize)
        var key = publicKey
        for block in 0...blockSize {
            if let remainder = smallPowers[key] { return block * blockSize + remainder }
            key = key * inverseBlock % modulus
        }
        preconditionFailure("Public key is outside the subject number's cycle")
    }

    package func loopSizes() -> [Int] { [loopSize(for: card), loopSize(for: door)] }
    public func solvePart1() -> Int { transform(door, loops: loopSize(for: card)) }
}
