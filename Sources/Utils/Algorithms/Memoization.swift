@inlinable public func memoize<In: Hashable, Out>(_ factory: @escaping (In) -> Out) -> (In) -> Out {
    memoize(recursive: { input, _ in factory(input) })
}

/// Returns a function that evaluates an acyclic recurrence. Recursive lookups and
/// subsequent calls to the returned function share the same cached results.
@inlinable public func memoize<State: Hashable, Value>(
    recursive evaluate: @escaping (State, (State) -> Value) -> Value
) -> (State) -> Value {
    var cache: [State: Value] = [:]
    func value(for state: State) -> Value {
        if let known = cache[state] { return known }
        let result = evaluate(state, value)
        cache.updateValue(result, forKey: state)
        return result
    }
    return value
}

@inlinable public func memoize<each In: Hashable, Out>(_ factory: @escaping (repeat each In) -> Out) -> (repeat each In) -> Out {
    var memo: [Container<repeat each In>: Out] = [:]
    return { (pack: repeat each In) -> Out in
        let container = Container(repeat each pack)
        if let result = memo[container] {
            return result
        } else {
            let result = factory(repeat each pack)
            memo[container] = result
            return result
        }
    }
}

@usableFromInline struct Container<each T> {
    @usableFromInline let value: (repeat each T)

    @inlinable init(_ value: repeat each T) {
        self.value = (repeat each value)
    }
}

extension Container: Equatable where repeat each T: Equatable {
    @inlinable static func == (lhs: Container<repeat each T>, rhs: Container<repeat each T>) -> Bool {
        for (left, right) in repeat (each lhs.value, each rhs.value) {
            guard left == right else { return false }
        }
        return true
    }
}

extension Container: Hashable where repeat each T: Hashable {
    @inlinable func hash(into hasher: inout Hasher) {
        for element in repeat each value {
            hasher.combine(element)
        }
    }
}
