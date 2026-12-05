import Graphs
import Utils

public final class AoC_2024_Day10 {
    private let trailsFromTrailheads: [Trails]

    public init(_ input: Input) throws {
        let heights: [[Int?]] = try input.wholeInput.lines.map { $0.map(\.wholeNumberValue) }
        let grid = GridGraph(width: heights.map(\.count).max() ?? 0, height: heights.count)

        func height(at position: GridGraph.Vertex) -> Int? {
            let row = heights[position.y]
            return row.indices.contains(position.x) ? row[position.x] : nil
        }

        let ascents = grid.filterEdges { edge in
            guard let currentHeight = height(at: edge.source), let nextHeight = height(at: edge.destination) else {
                return false
            }
            return nextHeight == currentHeight + 1
        }
        let positionsByHeight = Dictionary(grouping: grid.vertices(), by: height(at:))
        var trails: [GridGraph.Vertex: Trails] = [:]
        for summit in positionsByHeight[9, default: []] {
            trails[summit] = Trails(reachableSummits: [summit], trailCount: 1)
        }

        // Work down from the summits so the trails from each uphill neighbor are already known.
        for height in (0..<9).reversed() {
            for position in positionsByHeight[height, default: []] {
                let uphillTrails = ascents.outgoingEdges(of: position).compactMap { trails[$0.destination] }
                trails[position] = Trails(
                    reachableSummits: Set(uphillTrails.flatMap(\.reachableSummits)),
                    trailCount: uphillTrails.sum(of: \.trailCount)
                )
            }
        }
        trailsFromTrailheads = positionsByHeight[0, default: []].compactMap { trails[$0] }
    }

    public func solvePart1() -> Int {
        trailsFromTrailheads.sum { $0.reachableSummits.count }
    }

    public func solvePart2() -> Int {
        trailsFromTrailheads.sum(of: \.trailCount)
    }
}

private struct Trails {
    let reachableSummits: Set<GridGraph.Vertex>
    let trailCount: Int
}
