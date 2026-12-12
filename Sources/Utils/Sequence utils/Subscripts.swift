public extension Collection {
    @inlinable subscript(safe position: Index) -> Element? where Index == Int {
        let index = index(startIndex, offsetBy: position)
        return indices.contains(index) ? self[index] : nil
    }
}

public extension RandomAccessCollection {
    @inlinable func index(forRelativeIndex relativeIndex: Int) -> Index {
        index(startIndex, offsetBy: relativeIndex)
    }

    @inlinable subscript(relativeIndex relativeIndex: Int) -> Element {
        self[index(forRelativeIndex: relativeIndex)]
    }
}

public extension String {
    @inlinable subscript(relativeIndex i: Int) -> Character? {
        self[...][relativeIndex: i]
    }
}

public extension Substring {
    @inlinable subscript(relativeIndex relativeIndex: Int) -> Character? {
        guard relativeIndex < count else { return nil }
        return self[index(startIndex, offsetBy: relativeIndex)]
    }
}
