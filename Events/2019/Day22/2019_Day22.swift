import Utils

public final class AoC_2019_Day22 {
    // Every shuffle maps a position x to multiplier * x + offset, modulo the deck size.
    private struct Shuffle {
        var multiplier: Int128 = 1
        var offset: Int128 = 0

        func followed(by next: Self, modulo size: Int128) -> Self {
            Self(multiplier: next.multiplier * multiplier % size, offset: (next.multiplier * offset + next.offset) % size)
        }

        func repeated(_ count: Int, modulo size: Int128) -> Self {
            var result = Self(), power = self, exponent = count
            while exponent > 0 {
                if !exponent.isMultiple(of: 2) { result = result.followed(by: power, modulo: size) }
                power = power.followed(by: power, modulo: size)
                exponent /= 2
            }
            return result
        }
    }

    private let instructions: [Shuffle]

    public init(_ input: Input) throws {
        instructions = try input.wholeInput.lines.map { line in
            if line == "deal into new stack" { return Shuffle(multiplier: -1, offset: -1) }
            guard let argument = line.integers.first else { throw ParseError() }
            if line.hasPrefix("cut ") { return Shuffle(offset: -Int128(argument)) }
            guard line.hasPrefix("deal with increment ") else { throw ParseError() }
            return Shuffle(multiplier: Int128(argument))
        }
    }

    private func shuffle(deckSize: Int) -> Shuffle {
        instructions.reduce(Shuffle()) { $0.followed(by: $1, modulo: Int128(deckSize)) }
    }

    private func position(_ value: Int128, modulo size: Int128) -> Int { Int((value % size + size) % size) }

    public func solvePart1(deckSize: Int, card: Int) -> Int {
        let shuffle = shuffle(deckSize: deckSize)
        return position(shuffle.multiplier * Int128(card) + shuffle.offset, modulo: Int128(deckSize))
    }

    private func inverse(_ value: Int128, modulo size: Int128) -> Int128 {
        var (a, b) = (Int128(position(value, modulo: size)), size)
        var (x, y): (Int128, Int128) = (1, 0)
        while b != 0 {
            let quotient = a / b
            (a, b) = (b, a % b)
            (x, y) = (y, x - quotient * y)
        }
        precondition(a == 1, "The shuffle must permute all cards")
        return x
    }

    public func solvePart2(deckSize: Int, repetitions: Int, position index: Int) -> Int {
        let size = Int128(deckSize)
        let shuffle = shuffle(deckSize: deckSize).repeated(repetitions, modulo: size)
        return position((Int128(index) - shuffle.offset) * inverse(shuffle.multiplier, modulo: size), modulo: size)
    }
}
