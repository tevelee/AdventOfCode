extension Sequence where Element: Sequence, Element.Element: Equatable {
    /// Returns matching cells in row order, using zero-based column and row offsets.
    @inlinable public func coordinates(of value: Element.Element) -> some Sequence<(x: Int, y: Int)> {
        enumerated().lazy.flatMap { y, row in
            row.enumerated().lazy.compactMap { x, cell in
                cell == value ? (x: x, y: y) : nil
            }
        }
    }
}
