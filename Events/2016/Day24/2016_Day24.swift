import Algorithms
import Graphs
import Utils

public final class AoC_2016_Day24 {
    private let numbers: [Int], distances: [Int: [Int: Int]]

    public init(_ input: Input) throws {
        let rows: [[Character]] = try input.wholeInput.lines.map(Array.init)
        let ducts = GridGraph(covering: rows).filterVertices { cell in
            rows[cell.y].indices.contains(cell.x) && rows[cell.y][cell.x] != "#"
        }
        let stops = Dictionary(uniqueKeysWithValues: ducts.vertices().compactMap { cell in
            rows[cell.y][cell.x].wholeNumberValue.map { ($0, cell) }
        })
        guard stops[0] != nil else { throw ParseError() }
        numbers = stops.keys.filter { $0 != 0 }
        distances = stops.mapValues { origin in
            let lengths = ducts.unweightedDistances(from: origin)
            return stops.compactMapValues { lengths[$0] }
        }
    }

    private func shortestTour(returning: Bool) -> Int {
        numbers.permutations().compactMap { order -> Int? in
            let route = [0] + order + (returning ? [0] : [])
            var steps = 0
            for (from, to) in route.adjacentPairs() {
                guard let distance = distances[from]?[to] else { return nil }
                steps += distance
            }
            return steps
        }.min() ?? 0
    }

    public func solvePart1() -> Int { shortestTour(returning: false) }
    public func solvePart2() -> Int { shortestTour(returning: true) }
}
