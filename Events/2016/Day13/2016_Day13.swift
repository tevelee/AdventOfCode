import Graphs
import Utils

public final class AoC_2016_Day13 {
    private let favorite: Int
    public init(_ input: Input) throws {
        guard let number = try input.wholeInput.integers.first else { throw ParseError() }
        favorite = number
    }

    package func isWall(x: Int, y: Int) -> Bool {
        guard x >= 0 && y >= 0 else { return true }
        return !(x*x + 3*x + 2*x*y + y + y*y + favorite).nonzeroBitCount.isMultiple(of: 2)
    }

    private func search() -> some Sequence<(position: GridGraph.Vertex, steps: Int)> {
        let maze = LazyIncidenceGraph { (position: GridGraph.Vertex) in
            [GridDirection.up, .right, .down, .left].map { position.moved($0) }.filter { !self.isWall(x: $0.x, y: $0.y) }
        }
        return maze.search(from: .init(x: 1, y: 1), using: .bfs()).lazy.map { ($0.currentVertex, Int($0.depth())) }
    }

    public func solvePart1(targetX: Int, targetY: Int) -> Int {
        search().first { $0.position == .init(x: targetX, y: targetY) }?.steps ?? 0
    }

    public func solvePart2(steps: Int) -> Int { search().prefix { $0.steps <= steps }.count { _ in true } }
}
