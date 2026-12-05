import Collections
import Graphs
import Utils

public final class AoC_2024_Day18 {
    private typealias Position = GridGraph.Vertex
    private let bytes: [Position]
    private let grid: GridGraph
    private let offset: Int

    public init(_ input: Input, range: ClosedRange<Int>) throws {
        offset = range.lowerBound
        grid = GridGraph(width: range.count, height: range.count)
        bytes = try input.wholeInput.lines.map { line in
            let (x, y) = try line.integers.elements()
            return Position(x: x - range.lowerBound, y: y - range.lowerBound)
        }
    }

    public func solvePart1(limit: Int) -> Int {
        shortestPath(after: limit) ?? 0
    }

    public func solvePart2() -> String? {
        // A byte only corrupts its cell the first time it falls.
        let falls = OrderedSet(bytes.filter { (0..<grid.width).contains($0.x) && (0..<grid.height).contains($0.y) })
        var regions = DisjointSets<Position>()
        func restore(_ cell: Position) {
            regions.insert(cell)
            for edge in grid.outgoingEdges(of: cell) {
                regions.union(cell, edge.destination)
            }
        }

        for cell in grid.vertices() where !falls.contains(cell) { restore(cell) }
        guard !regions.areConnected(start, exit) else { return nil }

        // The fall that first cut the route is the first removal that opens it again.
        for cell in falls.reversed() {
            restore(cell)
            if regions.areConnected(start, exit) { return "\(cell.x + offset),\(cell.y + offset)" }
        }
        return nil
    }

    private var start: Position { Position(x: 0, y: 0) }
    private var exit: Position { Position(x: grid.width - 1, y: grid.height - 1) }

    private func shortestPath(after count: Int) -> Int? {
        let corrupted = Set(bytes.prefix(count))
        guard !corrupted.contains(start), !corrupted.contains(exit) else { return nil }
        let safeMemory = grid.filterVertices { !corrupted.contains($0) }
        let distances = safeMemory.unweightedDistances(from: start, storingIn: grid.vertexMap(repeating: nil))
        return distances[exit]
    }
}
