import Algorithms
import Collections
import Graphs
import Utils

public final class AoC_2026_Day12: Puzzle {
    private let rooms: [Character: (recursive: Diagram, mundane: Diagram)]

    public init(_ input: Input) throws {
        rooms = try input.wholeInput.paragraphs.chunks(ofCount: 3).reduce(into: [:]) { rooms, paragraphs in
            let (title, recursive, mundane) = try paragraphs.elements()
            guard let name = title.first?.wholeMatch(of: /Room "(.)":/)?.1.first else {
                throw ParseError("Invalid room: \(title)")
            }
            rooms[name] = (recursive.map(Array.init), mundane.map(Array.init))
        }
    }

    public func solvePart1(expansions: Int = 8) throws -> Int {
        let floor = product(sides, sides).map { Crossing(entrance: $0, exit: $1, tiles: 1) }
        let mundane = rooms.mapValues { $0.mundane.crossings(through: [".": floor]) }
        let workshop = iterate(from: mundane, times: expansions + 1) { crossings in
            rooms.mapValues { $0.recursive.crossings(through: crossings) }
        }
        guard let route = workshop["T"]?.first(where: { $0.entrance == .left && $0.exit == .right }) else {
            throw SolutionError("The receiving department can't be reached")
        }
        return route.tiles - 1
    }
}

private typealias Diagram = [[Character]]
private typealias Door = GridGraph.Vertex

private let sides = OrderedSet<GridDirection>.orthogonal

private struct Crossing {
    let entrance, exit: GridDirection
    let tiles: Int

    func hallway(around center: Door) -> Hallway {
        Hallway(source: center.moved(entrance), destination: center.moved(exit), tiles: tiles)
    }
}

private struct Hallway: EdgeProtocol {
    let source, destination: Door
    let tiles: Int
}

private extension Diagram {
    func crossings(through rooms: [Character: [Crossing]]) -> [Crossing] {
        let hallways = Algorithms.product(indices, indices).flatMap { x, y in
            rooms[self[y][x], default: []].map { $0.hallway(around: Door(x: 2 * x + 1, y: 2 * y + 1)) }
        }
        let map = InlineGraph(edges: hallways)
        return sides.flatMap { entrance in
            let tiles = map.shortestDistances(
                from: middleDoor(on: entrance),
                using: .dijkstra(weight: .init { hallway, _ in hallway.tiles })
            )
            return sides.compactMap { exit in
                tiles[middleDoor(on: exit)].map { Crossing(entrance: entrance, exit: exit, tiles: $0) }
            }
        }
    }

    func middleDoor(on side: GridDirection) -> Door {
        Door(x: count, y: count).moved(side, by: count)
    }
}
