import Graphs

/// Evaluates an acyclic recurrence, sharing each reachable state's result within this call.
@inlinable package func memoizedValue<State: Hashable, Value>(
    for target: State,
    _ evaluate: @escaping (State, (State) -> Value) -> Value
) -> Value {
    var cache: [State: Value] = [:]
    func value(for state: State) -> Value {
        if let known = cache[state] { return known }
        let result = evaluate(state, value)
        cache.updateValue(result, forKey: state)
        return result
    }
    return value(for: target)
}

/// Evaluates states in dependency order. A lookup reads the table's initial value or an earlier result.
@inlinable package func tabulatedValues<Table: MutablePropertyMap>(
    in dependencyOrder: some Sequence<Table.Key>,
    storingIn initial: Table,
    _ evaluate: (Table.Key, (Table.Key) -> Table.Value) -> Table.Value
) -> Table {
    dependencyOrder.reduce(into: initial) { table, state in
        let value = evaluate(state) { table[$0] }
        table[state] = value
    }
}

@inlinable package func tabulatedValues<State: Hashable, Value>(
    in dependencyOrder: some Sequence<State>,
    defaultValue: Value,
    _ evaluate: (State, (State) -> Value) -> Value
) -> DictionaryPropertyMap<State, Value> {
    tabulatedValues(in: dependencyOrder, storingIn: DictionaryPropertyMap(defaultValue: defaultValue), evaluate)
}
