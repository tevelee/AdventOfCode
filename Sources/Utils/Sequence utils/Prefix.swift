public extension Collection where Element: Equatable {
    @inlinable func hasPrefix(_ other: some Collection<Element>) -> Bool {
        starts(with: other)
    }
}
