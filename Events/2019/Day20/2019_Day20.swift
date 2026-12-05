import Collections
import Graphs
import Utils

public final class AoC_2019_Day20 {
    private typealias Tile = GridGraph.Vertex
    private typealias Distances = [[Int]]
    private static let unreachable = Int.max / 4
    private let corridors: Distances
    private let start, finish: Int
    private let portals: [(inner: Int, outer: Int)]

    public init(_ input: Input) throws {
        var letters: [Tile: Character] = [:]
        var floor: Set<Tile> = []
        for (y, row) in try input.wholeInput.lines.enumerated() {
            for (x, char) in row.enumerated() {
                let position = Tile(x: x, y: y)
                if char == "." { floor.insert(position) }
                if char.isUppercase { letters[position] = char }
            }
        }
        let directions: [GridDirection] = [.up, .right, .down, .left]
        var names: [String: [Int]] = [:], entrances: [Tile] = []
        for tile in floor {
            for direction in directions {
                guard let near = letters[tile.moved(direction)], let far = letters[tile.moved(direction, by: 2)] else { continue }
                let label = direction == .up || direction == .left ? String([far, near]) : String([near, far])
                names[label, default: []].append(entrances.count)
                entrances.append(tile)
            }
        }
        guard let start = names.removeValue(forKey: "AA")?.first, let finish = names.removeValue(forKey: "ZZ")?.first,
              let x = floor.minAndMaxValues(of: \.x), let y = floor.minAndMaxValues(of: \.y) else { throw ParseError() }
        self.start = start
        self.finish = finish
        portals = try names.values.map { indices in
            let (a, b) = try indices.elements()
            let tile = entrances[a]
            let outer = tile.x == x.min || tile.x == x.max || tile.y == y.min || tile.y == y.max
            return outer ? (b, a) : (a, b)
        }
        let tiles = floor
        let paths = LazyIncidenceGraph { (tile: Tile) in directions.map { tile.moved($0) }.filter(tiles.contains) }
        let indices = Dictionary(uniqueKeysWithValues: entrances.enumerated().map { ($1, $0) })
        corridors = entrances.map { entrance in
            var distance = Array(repeating: Self.unreachable, count: entrances.count)
            var visited: Set<Tile> = [entrance]
            var queue: Deque = [(entrance, 0)]
            while let (tile, steps) = queue.popFirst() {
                if let index = indices[tile] {
                    distance[index] = steps
                    if tile != entrance { continue }
                }
                for next in paths.successors(of: tile) where visited.insert(next).inserted {
                    queue.append((next, steps + 1))
                }
            }
            return distance
        }
    }

    private func closeWalkingPaths(_ distances: inout Distances) {
        for via in distances.indices {
            for from in distances.indices where distances[from][via] < Self.unreachable {
                for to in distances.indices {
                    let through = distances[from][via] + distances[via][to]
                    if through < distances[from][to] { distances[from][to] = through }
                }
            }
        }
    }

    public func solvePart1() -> Int {
        var distances = corridors
        for portal in portals {
            distances[portal.inner][portal.outer] = 1
            distances[portal.outer][portal.inner] = 1
        }
        closeWalkingPaths(&distances)
        return distances[start][finish]
    }

    // A round trip into a deeper maze begins and ends at inner portals of the current level.
    private func addDeeperPaths(from deeper: Distances, to distances: inout Distances) -> Bool {
        var improved = false
        for a in portals {
            for b in portals {
                let roundTrip = 2 + deeper[a.outer][b.outer]
                if roundTrip < distances[a.inner][b.inner] {
                    distances[a.inner][b.inner] = roundTrip
                    improved = true
                }
            }
        }
        return improved
    }

    package func recursiveDistance() -> Int? {
        var nested = corridors
        for i in nested.indices {
            for exit in [start, finish] { nested[exit][i] = Self.unreachable; nested[i][exit] = Self.unreachable }
        }
        closeWalkingPaths(&nested)
        while addDeeperPaths(from: nested, to: &nested) { closeWalkingPaths(&nested) }

        var surface = corridors
        _ = addDeeperPaths(from: nested, to: &surface)
        closeWalkingPaths(&surface)
        let cost = surface[start][finish]
        return cost == Self.unreachable ? nil : cost
    }

    public func solvePart2() -> Int { recursiveDistance() ?? 0 }
}
