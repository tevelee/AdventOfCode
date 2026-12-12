import Graphs
import Utils

public final class AoC_2023_Day23: Puzzle {
    private let tiles: [[Character]]
    private let trails: FilteredGraphView<GridGraph>
    private let entrance, exit: GridGraph.Vertex

    public init(_ input: Input) throws {
        let tiles: [[Character]] = try input.wholeInput.lines.map(Array.init)
        guard let top = tiles.first, let first = top.firstIndex(of: "."),
              let last = tiles.last?.firstIndex(of: ".") else { throw ParseError() }
        self.tiles = tiles
        trails = GridGraph(width: top.count, height: tiles.count).filterVertices { tiles[$0.y][$0.x] != "#" }
        entrance = .init(x: first, y: 0)
        exit = .init(x: last, y: tiles.count - 1)
    }

    public func solvePart1() -> Int {
        longestHike(respectingSlopes: true)
    }

    public func solvePart2() -> Int {
        longestHike(respectingSlopes: false)
    }

    private func longestHike(respectingSlopes: Bool) -> Int {
        let junctions = trails.vertices().filter { $0 == entrance || $0 == exit || trails.outDegree(of: $0) != 2 }
        let index = Dictionary(uniqueKeysWithValues: junctions.enumerated().map { ($1, $0) })
        let corridors = junctions.map {
            traceCorridors(from: $0, junctionIndex: index, respectingSlopes: respectingSlopes)
        }

        let finish = index[exit]!
        var visited = Array(repeating: false, count: junctions.count)

        // A dry trail can be walked in both directions. A simple hike uses at
        // most two corridors per junction, and just one at each endpoint.
        // Add the longest available corridors at each and count each edge once.
        func remainingDistanceBound(from start: Int) -> Int {
            var total = 0
            for junction in corridors.indices where !visited[junction] {
                var available = (junction == start || junction == finish) ? 1 : 2
                for corridor in corridors[junction] where !visited[corridor.destination] {
                    total += corridor.length
                    available -= 1
                    if available == 0 { break }
                }
            }
            return total / 2
        }

        let start = Hike(junction: index[entrance]!, distance: 0)
        return maximumScore(
            from: start,
            score: { $0.junction == finish ? $0.distance : nil },
            upperBound: { hike in
                if hike.junction == finish { return hike.distance }
                return respectingSlopes ? Int.max : hike.distance + remainingDistanceBound(from: hike.junction)
            }
        ) { hike, visit in
            visited[hike.junction] = true
            for corridor in corridors[hike.junction] where !visited[corridor.destination] {
                visit(Hike(junction: corridor.destination, distance: hike.distance + corridor.length))
            }
            visited[hike.junction] = false
        } ?? 0
    }

    private func traceCorridors(
        from junction: GridGraph.Vertex, junctionIndex: [GridGraph.Vertex: Int], respectingSlopes: Bool
    ) -> [Corridor] {
        trails.outgoingEdges(of: junction).compactMap { edge -> Corridor? in
            var previous = junction
            var current = edge.destination
            var length = 1
            while true {
                if respectingSlopes, !canLeave(previous, toward: current) { return nil }
                if let destination = junctionIndex[current] { return Corridor(destination: destination, length: length) }
                let next = trails.outgoingEdges(of: current).first { $0.destination != previous }!.destination
                previous = current
                current = next
                length += 1
            }
        }.sorted { $0.length > $1.length }
    }

    private func canLeave(_ tile: GridGraph.Vertex, toward next: GridGraph.Vertex) -> Bool {
        switch tiles[tile.y][tile.x] {
            case "^": next.y < tile.y
            case "v": next.y > tile.y
            case "<": next.x < tile.x
            case ">": next.x > tile.x
            default: true
        }
    }
}

private struct Hike {
    let junction: Int
    let distance: Int
}

private struct Corridor {
    let destination: Int
    let length: Int
}
