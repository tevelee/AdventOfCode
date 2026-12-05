import Utils

public final class AoC_2015_Day10 {
    private let digits: [UInt8]

    public init(_ input: Input) throws {
        digits = Array(try input.wholeInput.trimmingCharacters(in: .whitespacesAndNewlines).utf8)
    }

    private func describe(_ digits: [UInt8]) -> [UInt8] {
        var result: [UInt8] = []
        result.reserveCapacity(digits.count * 2)
        var start = 0
        while start < digits.count {
            let digit = digits[start]
            var end = start + 1
            while end < digits.count, digits[end] == digit { end += 1 }
            let count = end - start
            if count < 10 { result.append(UInt8(ascii: "0") + UInt8(count)) }
            else { result.append(contentsOf: String(count).utf8) }
            result.append(digit)
            start = end
        }
        return result
    }

    package func lookAndSay() -> String { String(decoding: describe(digits), as: UTF8.self) }
    public func solvePart1(iterations: Int) -> Int { (0..<iterations).reduce(digits) { digits, _ in describe(digits) }.count }
    public func solvePart2() -> Int { solvePart1(iterations: 50) }
}
