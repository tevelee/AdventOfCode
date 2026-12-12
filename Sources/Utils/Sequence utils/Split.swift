import AsyncAlgorithms

public extension AsyncSequence where Element: Equatable & Sendable {
    @inlinable func split(by element: Element) -> some AsyncSequence<[Element], any Error> {
        chunked(into: Array.self, on: { $0 != element }).filter(\.0).map(\.1)
    }
}
