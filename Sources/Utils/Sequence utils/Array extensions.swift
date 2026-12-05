extension Array {
    @inlinable public func rotatedClockwise<T>() -> [[T]] where Element == [T] {
        guard let firstRow = self.first else { return self }
        return firstRow.indices.map { x in
            reversed().map { $0[x] }
        }
    }
}

extension Array where Element: Hashable {
    @inlinable public func removingDuplicates() -> [Element] {
        var elements: Set<Element> = []
        return filter {
            elements.insert($0).inserted
        }
    }
}

extension Collection {
    @inlinable public func allPairs() -> some Sequence<(Element, Element)> {
        indices.lazy.flatMap { index in
            let first = self[index]
            return self[self.index(after: index)...].lazy.map { (first, $0) }
        }
    }
}

extension Sequence {
    @inlinable public func frequencies() -> [Element: Int] where Element: Hashable {
        reduce(into: [:]) { $0[$1, default: 0] += 1 } // more optimal .grouped(by: \.self).mapValues(\.count)
    }
}
