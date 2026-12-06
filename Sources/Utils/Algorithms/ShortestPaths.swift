import Graphs

/// Connects vertices by every move that reduces the remaining distance by exactly its cost.
@inlinable package func shortestPathGraph<Vertex: Hashable, Neighbors: Sequence<Vertex>>(
    distancesToGoal: [Vertex: Int],
    neighbors: @escaping (Vertex) -> Neighbors,
    cost: @escaping (Vertex, Vertex) -> Int = { _, _ in 1 }
) -> some IncidenceGraph<Vertex, SimpleEdge<Vertex>> {
    LazyIncidenceGraph { (from: Vertex) -> [Vertex] in
        guard let remaining = distancesToGoal[from] else { return [] }
        return neighbors(from).filter { to in
            guard let next = distancesToGoal[to] else { return false }
            return remaining - next == cost(from, to)
        }
    }
}
