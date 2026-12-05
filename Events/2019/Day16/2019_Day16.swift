import Utils

public final class AoC_2019_Day16 {
    private let signal: [Int]

    public init(_ input: Input) throws { signal = try input.wholeInput.compactMap(\.wholeNumberValue) }

    // After skipping the leading zeros, the pattern alternates blocks of +1 and -1 separated by zeros.
    private func phase(_ digits: [Int], startingAt offset: Int = 0) -> [Int] {
        var prefix = [0]
        for digit in digits { prefix.append(prefix.last! + digit) }
        return digits.indices.map { index in
            let length = offset + index + 1
            var sum = 0
            for start in stride(from: index, to: digits.count, by: 4 * length) {
                sum += prefix[min(start + length, digits.count)] - prefix[start]
                let negative = start + 2 * length
                if negative < digits.count { sum -= prefix[min(negative + length, digits.count)] - prefix[negative] }
            }
            return abs(sum) % 10
        }
    }

    private func message(in digits: ArraySlice<Int>) -> String { digits.prefix(8).map(String.init).joined() }

    public func solvePart1(phases: Int) -> String {
        let transformed = (0..<phases).reduce(signal) { digits, _ in phase(digits) }
        return message(in: transformed[...])
    }

    package func message(at offset: Int) -> String { message(in: signal.dropFirst(offset)) }

    public func solvePart2() -> String {
        let offset = signal.prefix(7).reduce(0) { 10 * $0 + $1 }
        let length = signal.count * 10_000
        guard offset < length else { return "" }
        var suffix = (offset..<length).map { signal[$0 % signal.count] }
        for _ in 0..<100 {
            if offset >= length / 2 {
                var sum = 0
                for index in suffix.indices.reversed() {
                    sum = (sum + suffix[index]) % 10
                    suffix[index] = sum
                }
            } else {
                suffix = phase(suffix, startingAt: offset)
            }
        }
        return message(in: suffix[...])
    }
}
