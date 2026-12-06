/// Applies a step the given number of times, returning the initial state for zero steps.
@inlinable public func iterate<State>(
    from initial: State, times: Int, _ step: (State) throws -> State
) rethrows -> State {
    precondition(times >= 0)
    var state = initial
    for _ in 0..<times {
        state = try step(state)
    }
    return state
}
