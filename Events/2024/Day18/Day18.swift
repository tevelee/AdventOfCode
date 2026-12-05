import Algorithms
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
        // Once the exit is cut off, each later prefix also blocks it.
        let firstBlockingIndex = bytes.indices.partitioningIndex { shortestPath(after: $0 + 1) == nil }
        guard firstBlockingIndex < bytes.endIndex else { return nil }
        let byte = bytes[firstBlockingIndex]
        return "\(byte.x + offset),\(byte.y + offset)"
    }

    private func shortestPath(after count: Int) -> Int? {
        let start = Position(x: 0, y: 0)
        let exit = Position(x: grid.width - 1, y: grid.height - 1)
        let corrupted = Set(bytes.prefix(count))
        guard !corrupted.contains(start), !corrupted.contains(exit) else { return nil }
        return grid.filterVertices { !corrupted.contains($0) }
            .search(from: start, using: .bfs())
            .first { $0.currentVertex == exit }
            .map { Int($0.depth()) }
    }
}
