extension Collection where Element: Equatable {
    @inlinable public func hasPrefix(_ other: some Collection<Element>) -> Bool {
        starts(with: other)
    }
}
