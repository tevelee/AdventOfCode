import Foundation

public extension Range<Int> {
    @inlinable var count: Int {
        upperBound - lowerBound
    }

    @inlinable func contains(_ element: Int) -> Bool {
        lowerBound <= element && element < upperBound
    }
}

public extension ClosedRange<Int> {
    @inlinable var count: Int {
        upperBound - lowerBound + 1
    }

    @inlinable func contains(_ element: Int) -> Bool {
        lowerBound <= element && element <= upperBound
    }

    @inlinable func intersects(with other: Self) -> Bool {
        overlaps(other)
    }
}
