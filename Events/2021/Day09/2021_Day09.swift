import Algorithms
import Graphs

public final class AoC_2021_Day9 {
    private let heights: [[Int]]
    private let heightmap: GridGraph

    public convenience init(_ input: Input) throws {
        self.init(try input.wholeInput)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ input: String) {
        heights = input.lines.map { $0.compactMap(\.wholeNumberValue) }
        heightmap = GridGraph(width: heights.first?.count ?? 0, height: heights.count)
    }

    private func height(at point: GridGraph.Vertex) -> Int {
        heights[point.y][point.x]
    }

    private lazy var lowPoints = heightmap.vertices().filter { point in
        heightmap.outgoingEdges(of: point).allSatisfy { height(at: point) < height(at: $0.destination) }
    }

    public func solvePart1() -> Int {
        lowPoints.sum { height(at: $0) + 1 }
    }

    public func solvePart2() -> Int {
        // Trace the flow uphill from each low point, stopping below the ridges.
        let uphill = heightmap.filterEdges { edge in
            let next = self.height(at: edge.destination)
            return next < 9 && next > self.height(at: edge.source)
        }
        let sizes = lowPoints.filter { height(at: $0) < 9 }.map { point in
            uphill.search(from: point, using: .bfs()).count { _ in true }
        }
        return sizes.max(count: 3).product()
    }
}
