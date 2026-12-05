import Collections
import Graphs

extension GridGraph {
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
