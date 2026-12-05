import Graphs
import Utils

public final class AoC_2024_Day12 {
    private let regions: [Region]

    public init(_ input: Input) throws {
        let garden: [[Character]] = try input.wholeInput.lines.map(Array.init)
        let grid = GridGraph(width: garden.map(\.count).max() ?? 0, height: garden.count)

        func plant(at plot: Plot) -> Character? {
            garden[plot.y][safe: plot.x]
        }

        let plots = grid.filterVertices { plant(at: $0) != nil }
        let connectedPlots = plots.filterEdges { plant(at: $0.source) == plant(at: $0.destination) }
        let plotsByRegion = connectedPlots.connectedComponents(using: .unionFind()).components
        regions = plotsByRegion.map { Region(Set($0)) }
    }

    public func solvePart1() -> Int {
        regions.sum { $0.area * $0.perimeter }
    }

    public func solvePart2() -> Int {
        regions.sum { $0.area * $0.sides }
    }
}

private struct Region {
    let area: Int
    let perimeter: Int
    let sides: Int

    init(_ plots: Set<Plot>) {
        var perimeter = 0
        var corners = 0
        for plot in plots {
            let north = plots.contains(plot.offset(-1, 0))
            let south = plots.contains(plot.offset(1, 0))
            let west = plots.contains(plot.offset(0, -1))
            let east = plots.contains(plot.offset(0, 1))
            perimeter += [north, south, west, east].count { !$0 }

            func corner(_ first: Bool, _ second: Bool, diagonal: Plot) -> Int {
                switch (first, second) {
                case (false, false): 1 // Convex corner
                case (true, true) where !plots.contains(diagonal): 1 // Concave corner
                default: 0
                }
            }
            corners += corner(north, west, diagonal: plot.offset(-1, -1))
            corners += corner(north, east, diagonal: plot.offset(-1, 1))
            corners += corner(south, west, diagonal: plot.offset(1, -1))
            corners += corner(south, east, diagonal: plot.offset(1, 1))
        }
        self.area = plots.count
        self.perimeter = perimeter
        self.sides = corners
    }
}

private typealias Plot = GridGraph.Vertex

private extension Plot {
    func offset(_ rows: Int, _ columns: Int) -> Self {
        Self(x: x + columns, y: y + rows)
    }
}
