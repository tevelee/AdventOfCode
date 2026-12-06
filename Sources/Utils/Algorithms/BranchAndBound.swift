/// Finds the greatest attainable score in a finite search tree, or nil if no state scores.
/// A state's upper bound must cover every score reachable from it.
/// Each visit finishes before the next sibling, so callers can mark and undo a move in place.
@inlinable package func maximumScore<State, Score: Comparable>(
    from initial: State,
    score: (State) -> Score?,
    upperBound: (State) -> Score,
    onImprovement: (State, Score) -> Void = { _, _ in },
    forEachSuccessor: @escaping (State, (State) -> Void) -> Void
) -> Score? {
    var best: Score?
    func visit(_ state: State) {
        if let value = score(state), best.map({ value > $0 }) ?? true {
            best = value
            onImprovement(state, value)
        }
        if let best, upperBound(state) <= best { return }
        forEachSuccessor(state, visit)
    }
    visit(initial)
    return best
}
