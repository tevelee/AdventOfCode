import Collections
import Graphs

package extension GridGraph {
    @inlinable func contains(_ point: Vertex) -> Bool {
        (0..<width).contains(point.x) && (0..<height).contains(point.y)
    }

    /// Visits the starting cell and successive in-bounds cells along a nonzero vector.
    @inlinable func ray(from start: Vertex, by step: (dx: Int, dy: Int)) -> some RandomAccessCollection<Vertex> {
        precondition(step != (0, 0))
        func stepsToEdge(from position: Int, by delta: Int, size: Int) -> Int {
            if delta > 0 { return (size - 1 - position) / delta }
            if delta < 0 { return -(position / delta) }
            return .max
        }
        let count = contains(start) ? 1 + min(
            stepsToEdge(from: start.x, by: step.dx, size: width),
            stepsToEdge(from: start.y, by: step.dy, size: height)
        ) : 0
        return (0..<count).lazy.map { offset in
            Vertex(x: start.x + offset * step.dx, y: start.y + offset * step.dy)
        }
    }

    @inlinable func ray(from start: Vertex, toward direction: GridDirection) -> some RandomAccessCollection<Vertex> {
        ray(from: start, by: Self.delta(for: direction))
    }

    /// Covers the bounding rectangle of the rows, including gaps in shorter rows.
    init<Rows: Collection>(
        covering rows: Rows, allowedDirections: OrderedSet<GridDirection> = .orthogonal
    ) where Rows.Element: Collection {
        self.init(width: rows.maxValue(of: \.count) ?? 0, height: rows.count, allowedDirections: allowedDirections)
    }
}

package extension GridGraph.Vertex {
    @inlinable func moved(_ direction: GridDirection, by steps: Int = 1) -> Self {
        let (dx, dy) = GridGraph.delta(for: direction)
        return Self(x: x + dx * steps, y: y + dy * steps)
    }
}

package extension GridDirection {
    var quarterTurns: (left: Self, right: Self) {
        switch self {
            case .up: (.left, .right)
            case .right: (.up, .down)
            case .down: (.right, .left)
            case .left: (.down, .up)
            case .upRight: (.upLeft, .downRight)
            case .downRight: (.upRight, .downLeft)
            case .downLeft: (.downRight, .upLeft)
            case .upLeft: (.downLeft, .upRight)
        }
    }
}
