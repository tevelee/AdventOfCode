import Graphs

extension IncidenceGraph where VertexDescriptor: Hashable {
    /// The fewest edges from the source to each reachable vertex.
    @inlinable package func unweightedDistances(from source: VertexDescriptor) -> [VertexDescriptor: Int] {
        Dictionary(uniqueKeysWithValues: search(from: source, using: .bfs()).lazy.map { visit in
            (visit.currentVertex, Int(visit.depth()))
        })
    }
}
