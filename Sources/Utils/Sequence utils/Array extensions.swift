public extension Array {
    @inlinable func rotatedClockwise<T>() -> [[T]] where Element == [T] {
        guard let firstRow = first else { return self }
        return firstRow.indices.map { x in
            reversed().map { $0[x] }
        }
    }
}

public extension Array where Element: Hashable {
    @inlinable func removingDuplicates() -> [Element] {
        var elements: Set<Element> = []
        return filter {
            elements.insert($0).inserted
        }
    }
}

public extension Collection {
    @inlinable func allPairs() -> some Sequence<(Element, Element)> {
        indices.lazy.flatMap { index in
            let first = self[index]
            return self[self.index(after: index)...].lazy.map { (first, $0) }
        }
    }
}

public extension Sequence {
    @inlinable func frequencies() -> [Element: Int] where Element: Hashable {
        reduce(into: [:]) { $0[$1, default: 0] += 1 } // more optimal .grouped(by: \.self).mapValues(\.count)
    }
}
