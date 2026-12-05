import Utils

public final class AoC_2016_Day19 {
    private let elves: Int
    public init(_ input: Input) throws {
        guard let elves = try input.wholeInput.integers.first, elves > 0 else { throw ParseError() }
        self.elves = elves
    }

    private func largestPower(of base: Int) -> Int {
        var power = 1
        while power <= elves / base { power *= base }
        return power
    }

    public func solvePart1() -> Int {
        // Every complete round eliminates alternate elves. Powers of two reset the winner to one.
        2 * (elves - largestPower(of: 2)) + 1
    }

    public func solvePart2() -> Int {
        // After a power of three the winner advances by one, then by two once half the circle is gone.
        let power = largestPower(of: 3), remainder = elves - power
        return switch remainder {
        case 0: power
        case 1...power: remainder
        default: remainder + (remainder - power)
        }
    }
}
