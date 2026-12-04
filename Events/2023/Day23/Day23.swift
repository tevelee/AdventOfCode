import Graphs
import Utils

public final class AoC_2023_Day23 {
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
        let corridors = junctions.map { junction in
            trails.outgoingEdges(of: junction).compactMap { edge -> Corridor? in
                var previous = junction
                var current = edge.destination
                var length = 1
                while true {
                    if respectingSlopes && !canLeave(previous, toward: current) { return nil }
                    if let destination = index[current] { return Corridor(destination: destination, length: length) }
                    let next = trails.outgoingEdges(of: current).first { $0.destination != previous }!.destination
                    previous = current
                    current = next
                    length += 1
                }
            }
        }

        // Every hike must take the final corridor if it is the only way to the exit.
        let finish = index[exit]!
        let approaches = corridors.indices.flatMap { origin in
            corridors[origin].filter { $0.destination == finish }.map { (origin, $0.length) }
        }
        let (goal, finalDistance) = approaches.count == 1 ? approaches[0] : (finish, 0)
        var visited = Array(repeating: false, count: junctions.count)
        var longest = 0
        func hike(from junction: Int, distance: Int) {
            if junction == goal {
                longest = max(longest, distance + finalDistance)
                return
            }
            visited[junction] = true
            for corridor in corridors[junction] where !visited[corridor.destination] {
                hike(from: corridor.destination, distance: distance + corridor.length)
            }
            visited[junction] = false
        }
        hike(from: index[entrance]!, distance: 0)
        return longest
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

private struct Corridor {
    let destination: Int
    let length: Int
}
