extension Dictionary where Value: Hashable {
    @inlinable public var flipped: [Value: Key] {
        Dictionary<Value, [Key]>(grouping: keys, by: { self[$0]! }).compactMapValues(\.first)
    }
}

extension Dictionary where Value == Int {
    /// Each successor inherits its source's count, including repeated successors.
    @inlinable package func distributingCounts<Successors: Sequence>(
        to successors: (Key) -> Successors
    ) -> [Successors.Element: Int] where Successors.Element: Hashable {
        reduce(into: [:]) { counts, entry in
            for successor in successors(entry.key) {
                counts[successor, default: 0] += entry.value
            }
        }
    }
}

extension Dictionary {
    @inlinable public func mapKeys<NewKey: Hashable>(_ transform: (Key) -> NewKey, uniquingKeysWith: (Value, Value) -> Value = takeNewest) -> [NewKey: Value] {
        Dictionary<NewKey, Value>(map { (transform($0.key), $0.value) }, uniquingKeysWith: uniquingKeysWith)
    }
}
