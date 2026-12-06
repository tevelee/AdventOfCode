import Algorithms
import AsyncAlgorithms

extension Sequence {
    /// Returns every element with the greatest score, in encounter order.
    package func maxima<Score: Comparable>(by score: (Element) throws -> Score) rethrows -> [Element] {
        try extrema(by: score, preferring: >)
    }

    /// Returns every element with the least score, in encounter order.
    package func minima<Score: Comparable>(by score: (Element) throws -> Score) rethrows -> [Element] {
        try extrema(by: score, preferring: <)
    }

    private func extrema<Score: Comparable>(
        by score: (Element) throws -> Score, preferring better: (Score, Score) -> Bool
    ) rethrows -> [Element] {
        var iterator = makeIterator()
        guard let first = iterator.next() else { return [] }
        var best = try score(first)
        var matches = [first]
        while let element = iterator.next() {
            let value = try score(element)
            if better(value, best) {
                best = value
                matches = [element]
            } else if value == best {
                matches.append(element)
            }
        }
        return matches
    }

    @inlinable public func max<T: Comparable>(by property: (Element) throws -> T) rethrows -> Element? {
        try self.max { try property($0) < property($1) }
    }

    @inlinable public func maxValue<T: Comparable, E>(of property: (Element) throws(E) -> T) throws(E) -> T? {
        try extremeValue(of: property, preferring: >)
    }

    @inlinable public func min<T: Comparable>(by property: (Element) throws -> T) rethrows -> Element? {
        try self.min { try property($0) < property($1) }
    }

    @inlinable public func minValue<T: Comparable, E>(of property: (Element) throws(E) -> T) throws(E) -> T? {
        try extremeValue(of: property, preferring: <)
    }

    @inlinable internal func extremeValue<Value, E>(
        of project: (Element) throws(E) -> Value,
        preferring isBetter: (Value, Value) -> Bool
    ) throws(E) -> Value? {
        var iterator = makeIterator()
        guard let first = iterator.next() else { return nil }
        var best = try project(first)
        while let element = iterator.next() {
            let candidate = try project(element)
            if isBetter(candidate, best) { best = candidate }
        }
        return best
    }

    @inlinable public func minAndMax<T: Comparable>(of property: (Element) throws -> T) rethrows -> (min: Element, max: Element)? {
        try minAndMax(by: { try property($0) < property($1) })
    }

    @inlinable public func minAndMaxValues<T: Comparable>(of property: (Element) throws -> T) rethrows -> (min: T, max: T)? {
        try minAndMax(by: { try property($0) < property($1) }).map { try (property($0.min), property($0.max)) }
    }

    @inlinable public func sum<T: Numeric>(of property: (Element) throws -> T) rethrows -> T {
        try reduce(into: 0) { $0 += try property($1) }
    }

    @inlinable public func sum<T: Numeric>(of property: (Element) async throws -> T) async rethrows -> T {
        try await reduce(into: 0) { $0 += try await property($1) }
    }

    @inlinable public func product<T: Numeric>(of property: (Element) throws -> T) rethrows -> T {
        try reduce(into: 1) { $0 *= try property($1) }
    }

    @inlinable public func product<T: Numeric>(of property: (Element) async throws -> T) async rethrows -> T {
        try await reduce(into: 1) { $0 *= try await property($1) }
    }

    @inlinable public func reduce<T: Numeric, E>(into: T, next: (inout T, Element) async throws(E) -> Void) async throws(E) -> T {
        var result: T = into
        for element in self {
            try await next(&result, element)
        }
        return result
    }

    @inlinable public var first: Element? {
        for element in self {
            return element
        }
        return nil
    }
}

extension Sequence where Element: Equatable {
    /// Returns true for an empty sequence or when all elements are equal.
    @inlinable public func areSame() -> Bool {
        adjacentPairs().allSatisfy(==)
    }
}

extension Sequence where Element: Numeric {
    @inlinable public func sum() -> Element {
        sum { $0 }
    }

    @inlinable public func product() -> Element {
        product { $0 }
    }
}

extension AsyncSequence {
    @inlinable public func collect() async rethrows -> [Element] {
        try await Array(self)
    }

    @inlinable public func sum<T: Numeric>(of property: (Element) -> T) async rethrows -> T {
        try await reduce(into: 0) { $0 += property($1) }
    }

    @inlinable public func product<T: Numeric>(of property: (Element) -> T) async rethrows -> T {
        try await reduce(into: 1) { $0 *= property($1) }
    }

    @inlinable public func count(where condition: @escaping @Sendable (Element) throws -> Bool) async throws -> Int where Element: Sendable {
        try await filter(condition).count
    }

    @inlinable public var count: Int {
        get async throws {
            try await reduce(0) { result, _ in result + 1 }
        }
    }

    @inlinable public var first: Element? {
        get async throws(Failure) {
            for try await element in self {
                return element
            }
            return nil
        }
    }
}

extension AsyncSequence where Element: Numeric {
    @inlinable public func sum() async rethrows -> Element {
        try await sum { $0 }
    }
}
