import Utils

@MainActor
public final class AoC_2025_Day2: Puzzle {
    private let ranges: [ClosedRange<Int>]

    public nonisolated init(_ input: Input) throws {
        ranges = try input.wholeInput
            .split(separator: /\,|\n/)
            .map { try $0.split("-").compactMap(Int.init).elements() }
            .map { ClosedRange(uncheckedBounds: $0) }
    }

    public func solvePart1() -> Int {
        solve { number, _ in
            Self.nextInvalid(after: number, repetitions: 2)
        }
    }

    public func solvePart2() -> Int {
        solve { number, bound in
            let digits = bound.digits.count
            guard digits >= 2 else { return bound + 1 }
            return (2...digits).map { repetitions in
                Self.nextInvalid(after: number, repetitions: repetitions)
            }.min()!
        }
    }
    
    public func solve(next: @escaping (Int, Int) -> Int) -> Int {
        ranges.sum { range in
            let first = next(range.lowerBound - 1, range.upperBound)
            return sequence(first: first) { next($0, range.upperBound) }
                .lazy.prefix { $0 <= range.upperBound }
                .sum()
        }
    }
    
    private static func nextInvalid(after number: Int, repetitions: Int) -> Int {
        let digits = number.digits
        
        guard digits.count.isMultiple(of: repetitions) && !digits.allSatisfy({ $0 == 9 }) else {
            return nextInvalid(after: pow10(digits.count), repetitions: repetitions)
        }
        let segmentLength = digits.count / repetitions
        let placeValue = pow10(segmentLength)
        let segment = number / pow10(digits.count - segmentLength)

        func repeating(segment: Int) -> Int {
            var candidate = 0
            for _ in 1 ... repetitions {
                candidate = candidate * placeValue + segment
            }
            return candidate
        }
        
        let candidate = repeating(segment: segment)
        return candidate > number ? candidate : repeating(segment: segment + 1)
    }
    
    private static let pow10 = memoize { pow($0, base: 10) }
}

private extension Int {
    var digits: [Int] {
        var digits: [Int] = []
        var n = abs(self)
        if n == 0 {
            return [0]
        }
        while n > 0 {
            digits.append(n % 10)
            n /= 10
        }
        return digits.reversed()
    }
}
