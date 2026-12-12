public extension Dictionary where Value: Hashable {
    @inlinable var flipped: [Value: Key] {
        [Value: Key](lazy.map { ($0.value, $0.key) }, uniquingKeysWith: takeOldest)
    }
}

package extension Dictionary where Value == Int {
    /// Each successor inherits its source's count, including repeated successors.
    @inlinable func distributingCounts<Successors: Sequence>(
        to successors: (Key) -> Successors
    ) -> [Successors.Element: Int] where Successors.Element: Hashable {
        reduce(into: [:]) { counts, entry in
            for successor in successors(entry.key) {
                counts[successor, default: 0] += entry.value
            }
        }
    }
}

public extension Dictionary {
    @inlinable func mapKeys<NewKey: Hashable>(_ transform: (Key) -> NewKey, uniquingKeysWith: (Value, Value) -> Value = takeNewest) -> [NewKey: Value] {
        [NewKey: Value](map { (transform($0.key), $0.value) }, uniquingKeysWith: uniquingKeysWith)
    }
}
