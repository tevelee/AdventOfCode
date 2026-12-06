extension Sequence {
    @inlinable public func elements() throws(DestructuringError) -> (Element, Element) {
        var iterator = makeIterator()
        guard let first = iterator.next(), let second = iterator.next() else { throw .notEnoughElements }
        guard iterator.next() == nil else { throw .tooManyElements }
        return (first, second)
    }

    @inlinable public func elements() throws(DestructuringError) -> (Element, Element, Element) {
        var iterator = makeIterator()
        guard let first = iterator.next(),
              let second = iterator.next(),
              let third = iterator.next() else { throw .notEnoughElements }
        guard iterator.next() == nil else { throw .tooManyElements }
        return (first, second, third)
    }

    @inlinable public func elements() throws(DestructuringError) -> (Element, Element, Element, Element) {
        var iterator = makeIterator()
        guard let first = iterator.next(),
              let second = iterator.next(),
              let third = iterator.next(),
              let fourth = iterator.next() else { throw .notEnoughElements }
        guard iterator.next() == nil else { throw .tooManyElements }
        return (first, second, third, fourth)
    }
}

extension StringProtocol where Self.SubSequence == Substring {
    public func split(_ separator: String, maxSplits: Int = .max, omittingEmptySubsequences: Bool = true) -> [String] {
        split(separator: separator, maxSplits: maxSplits, omittingEmptySubsequences: omittingEmptySubsequences).map(String.init)
    }
}

public enum DestructuringError: Error {
    case notEnoughElements
    case tooManyElements
}
