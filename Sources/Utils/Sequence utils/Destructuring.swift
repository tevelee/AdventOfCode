public extension Sequence {
    @inlinable func elements() throws(DestructuringError) -> (Element, Element) {
        var iterator = makeIterator()
        guard let first = iterator.next(), let second = iterator.next() else { throw .notEnoughElements }
        guard iterator.next() == nil else { throw .tooManyElements }
        return (first, second)
    }

    @inlinable func elements() throws(DestructuringError) -> (Element, Element, Element) {
        var iterator = makeIterator()
        guard let first = iterator.next(),
              let second = iterator.next(),
              let third = iterator.next() else { throw .notEnoughElements }
        guard iterator.next() == nil else { throw .tooManyElements }
        return (first, second, third)
    }

    @inlinable func elements() throws(DestructuringError) -> (Element, Element, Element, Element) {
        var iterator = makeIterator()
        guard let first = iterator.next(),
              let second = iterator.next(),
              let third = iterator.next(),
              let fourth = iterator.next() else { throw .notEnoughElements }
        guard iterator.next() == nil else { throw .tooManyElements }
        return (first, second, third, fourth)
    }
}

public extension StringProtocol where Self.SubSequence == Substring {
    func split(_ separator: String, maxSplits: Int = .max, omittingEmptySubsequences: Bool = true) -> [String] {
        split(separator: separator, maxSplits: maxSplits, omittingEmptySubsequences: omittingEmptySubsequences).map(String.init)
    }
}

public enum DestructuringError: Error {
    case notEnoughElements
    case tooManyElements
}
