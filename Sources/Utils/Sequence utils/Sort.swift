public extension Collection {
    @inlinable func sorted<T: Comparable>(by selector: (Element) -> T) -> [Element] {
        sorted(by: selector, comparator: <)
    }

    @inlinable func sorted<T: Comparable>(by selector: (Element) -> T, comparator: (T, T) -> Bool) -> [Element] {
        sorted { comparator(selector($0), selector($1)) }
    }
}
