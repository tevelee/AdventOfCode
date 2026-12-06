import Collections
import Graphs

extension GridGraph {
    @inlinable package func contains(_ point: Vertex) -> Bool {
        (0..<width).contains(point.x) && (0..<height).contains(point.y)
    }

    /// Visits the starting cell and successive in-bounds cells along a nonzero vector.
    @inlinable package func ray(from start: Vertex, by step: (dx: Int, dy: Int)) -> some Sequence<Vertex> {
        precondition(step != (0, 0))
        return sequence(first: start) { point in
            let (x, xOverflow) = point.x.addingReportingOverflow(step.dx)
            let (y, yOverflow) = point.y.addingReportingOverflow(step.dy)
            return xOverflow || yOverflow ? nil : Vertex(x: x, y: y)
        }.lazy.prefix(while: contains)
    }

    @inlinable package func ray(from start: Vertex, toward direction: GridDirection) -> some Sequence<Vertex> {
        ray(from: start, by: Self.delta(for: direction))
    }

    /// Covers the bounding rectangle of the rows, including gaps in shorter rows.
    package init<Rows: Collection>(
        covering rows: Rows, allowedDirections: OrderedSet<GridDirection> = .orthogonal
    ) where Rows.Element: Collection {
        self.init(width: rows.maxValue(of: \.count) ?? 0, height: rows.count, allowedDirections: allowedDirections)
    }
}

extension GridGraph.Vertex {
    @inlinable package func moved(_ direction: GridDirection, by steps: Int = 1) -> Self {
        let (dx, dy) = GridGraph.delta(for: direction)
        return Self(x: x + dx * steps, y: y + dy * steps)
    }
}

extension GridDirection {
    package var quarterTurns: (left: Self, right: Self) {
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
