import Algorithms

extension FixedWidthInteger {
    /// Builds a value from most-significant to least-significant digit. Empty digits give zero.
    /// The radix must be at least two, each digit must be in `0..<radix`, and the result must fit in `Self`.
    @inlinable public init(digits: some Sequence<Self>, radix: Self = 10) {
        precondition(radix >= 2)
        self = digits.reduce(0) { value, digit in
            precondition((0..<radix).contains(digit))
            return value * radix + digit
        }
    }
}

extension String {
    @inlinable public var lazyIntegers: some Sequence<Int> {
        self[...].lazyIntegers
    }

    @inlinable public var integers: [Int] {
        self[...].integers
    }
}

extension Substring {
    @inlinable public var lazyIntegers: some Sequence<Int> {
        lazy.chunked { $0.isWholeNumber || $0 == "-" }.filter(\.0).compactMap { Int($0.1) }
    }

    @inlinable public var integers: [Int] {
        Array(lazyIntegers)
    }
}
