import Algorithms
import Utils

public final class AoC_2019_Day4 {
    private let range: ClosedRange<Int>

    public init(_ input: Input) throws {
        let bounds = try input.wholeInput.split(separator: "-").map { Int($0.trimmingCharacters(in: .whitespacesAndNewlines)) }
        guard bounds.count == 2, let low = bounds[0], let high = bounds[1], low <= high else { throw ParseError() }
        range = low...high
    }

    private lazy var passwords: [Int] = {
        // Build only six-digit numbers whose digits never decrease.
        func appendDigits(to prefix: Int, startingAt first: Int, remaining: Int) -> [Int] {
            guard remaining > 0 else { return range.contains(prefix) ? [prefix] : [] }
            return (first...9).flatMap { appendDigits(to: 10 * prefix + $0, startingAt: $0, remaining: remaining - 1) }
        }
        return appendDigits(to: 0, startingAt: 1, remaining: 6)
    }()

    private func countPasswords(withGroupLength accepts: (Int) -> Bool) -> Int {
        passwords.count { String($0).chunked(by: ==).contains { accepts($0.count) } }
    }

    public func solvePart1() -> Int { countPasswords { $0 >= 2 } }
    public func solvePart2() -> Int { countPasswords { $0 == 2 } }
}
