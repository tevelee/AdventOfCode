import Utils

public final class AoC_2022_Day25: Puzzle {
    private let input: Input

    public init(_ input: Input) {
        self.input = input
    }

    public func solve() async throws -> String {
        var total = 0
        for try await number in input.lines {
            total += try Self.value(of: number)
        }
        return Self.snafu(from: total)
    }

    // Balanced base five uses digits from -2 through 2.
    private static let digits: [Character] = ["=", "-", "0", "1", "2"]

    private static func value(of snafu: String) throws -> Int {
        try snafu.reduce(0) { number, symbol in
            guard let digit = digits.firstIndex(of: symbol) else { throw ParseError() }
            return number * 5 + (digit - 2)
        }
    }

    private static func snafu(from number: Int) -> String {
        var result: [Character] = []
        var value = number
        repeat {
            var (quotient, digit) = value.quotientAndRemainder(dividingBy: 5)
            if digit > 2 {
                digit -= 5
                quotient += 1
            } else if digit < -2 {
                digit += 5
                quotient -= 1
            }
            result.append(digits[digit + 2])
            value = quotient
        } while value != 0
        return String(result.reversed())
    }
}
