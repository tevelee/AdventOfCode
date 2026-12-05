import Collections
import Graphs
import Utils

public final class AoC_2019_Day18 {
    private typealias Tile = GridGraph.Vertex
    private typealias Map = [Tile: Character]
    private let map: Map

    public init(_ input: Input) throws {
        var map: Map = [:]
        for (y, row) in try input.wholeInput.lines.enumerated() {
            for (x, tile) in row.enumerated() where tile != "#" {
                map[Tile(x: x, y: y)] = tile
            }
        }
        self.map = map
    }

    private struct Keys: OptionSet, Hashable {
        let rawValue: UInt32
        init(rawValue: UInt32) { self.rawValue = rawValue }
        init(_ letter: Character) {
            rawValue = 1 << (letter.lowercased().utf8.first! - UInt8(ascii: "a"))
        }
    }

    private struct Passage {
        var required: Keys
        let distance: Int

        func dominates(_ other: Self) -> Bool {
            distance <= other.distance && required.isSubset(of: other.required)
        }
    }

    private struct Route {
        let destination: Tile
        let key: Keys
        let passage: Passage
    }

    private struct Expedition: Hashable {
        var robots: [Tile]
        var collected: Keys = []
    }

    // Keep alternative routes when a detour avoids a locked door.
    private func routes(from source: Tile, in map: Map) -> [Route] {
        let initial = Passage(required: [], distance: 0)
        var frontier: Deque = [(source, initial)]
        var visits = [source: [initial]]
        var routes: [Route] = []
        let directions: [GridDirection] = [.up, .right, .down, .left]
        while let (tile, passage) = frontier.popFirst() {
            for direction in directions {
                let next = tile.moved(direction)
                guard let content = map[next] else { continue }
                var path = Passage(required: passage.required, distance: passage.distance + 1)
                if content.isUppercase { path.required.insert(Keys(content)) }
                guard !visits[next, default: []].contains(where: { $0.dominates(path) }) else { continue }
                visits[next, default: []].removeAll { path.dominates($0) }
                visits[next, default: []].append(path)
                if content.isLowercase {
                    let key = Keys(content)
                    routes.append(Route(destination: next, key: key, passage: path))
                    path.required.insert(key)
                }
                frontier.append((next, path))
            }
        }
        return routes
    }

    private func shortestCollection(in map: Map) -> Int {
        let starts = map.compactMap { $0.value == "@" ? $0.key : nil }
        let keyTiles = map.filter { $0.value.isLowercase }
        let allKeys = keyTiles.values.reduce(into: Keys()) { $0.insert(Keys($1)) }
        let routes = Dictionary(uniqueKeysWithValues: (starts + keyTiles.keys).map { ($0, self.routes(from: $0, in: map)) })
        var cache: [Expedition: Int] = [:]
        func remainingDistance(_ expedition: Expedition) -> Int {
            if expedition.collected == allKeys { return 0 }
            if let cached = cache[expedition] { return cached }
            var best = Int.max
            for (index, robot) in expedition.robots.enumerated() {
                for route in routes[robot, default: []] where !expedition.collected.contains(route.key)
                    && route.passage.required.isSubset(of: expedition.collected) {
                    var next = expedition
                    next.robots[index] = route.destination
                    next.collected.insert(route.key)
                    let suffix = remainingDistance(next)
                    if suffix < Int.max { best = min(best, route.passage.distance + suffix) }
                }
            }
            cache[expedition] = best
            return best
        }
        return remainingDistance(Expedition(robots: starts))
    }

    public func solvePart1() -> Int { shortestCollection(in: map) }

    public func solvePart2() -> Int {
        let entrances = map.filter { $0.value == "@" }
        guard entrances.count == 1, let center = entrances.keys.first else { return shortestCollection(in: map) }
        var vault = map
        vault[center] = nil
        for direction: GridDirection in [.up, .right, .down, .left] { vault[center.moved(direction)] = nil }
        for direction: GridDirection in [.upRight, .downRight, .upLeft, .downLeft] { vault[center.moved(direction)] = "@" }
        return shortestCollection(in: vault)
    }
}
