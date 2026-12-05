import Utils

public final class AoC_2017_Day1 {
    private let digits: [Int]

    public init(_ input: Input) throws {
        digits = try input.wholeInput.compactMap(\.wholeNumberValue)
    }

    public func solvePart1() -> Int { captcha(offset: 1) }
    public func solvePart2() -> Int { captcha(offset: digits.count / 2) }

    private func captcha(offset: Int) -> Int {
        digits.indices.sum { digits[$0] == digits[($0 + offset) % digits.count] ? digits[$0] : 0 }
    }
}
