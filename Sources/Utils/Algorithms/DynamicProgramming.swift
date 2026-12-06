/// Evaluates an acyclic recurrence, sharing each reachable state's result within this call.
@inlinable package func memoizedValue<State: Hashable, Value>(
    for target: State,
    _ evaluate: @escaping (State, (State) -> Value) -> Value
) -> Value {
    memoize(recursive: evaluate)(target)
}
