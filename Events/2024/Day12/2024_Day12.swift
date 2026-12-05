import Graphs
import Utils

public final class AoC_2024_Day12 {
    private let garden: [Plot: Character]

    public init(_ input: Input) throws {
        var garden: [Plot: Character] = [:]
        for (row, line) in try input.wholeInput.lines.enumerated() {
            for (column, plant) in line.enumerated() {
                garden[Plot(row: row, column: column)] = plant
            }
        }
        self.garden = garden
    }

    public func solvePart1() -> Int {
        regions.sum { $0.area * $0.perimeter }
    }

    public func solvePart2() -> Int {
        regions.sum { $0.area * $0.sides }
    }

    private lazy var regions: [Region] = {
        let garden = self.garden
        let graph = LazyIncidenceGraph { (plot: Plot) in
            plot.neighbors.filter { garden[$0] == garden[plot] }
        }
        var remaining = Set(garden.keys)
        var regions: [Region] = []
        while let seed = remaining.first {
            let plots = Set(graph.search(from: seed, using: .bfs()).map(\.currentVertex))
            remaining.subtract(plots)
            regions.append(Region(plots))
        }
        return regions
    }()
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
                if !first && !second { return 1 } // Convex corner
                if first && second && !plots.contains(diagonal) { return 1 } // Concave corner
                return 0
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

private struct Plot: Hashable {
    let row, column: Int

    func offset(_ rows: Int, _ columns: Int) -> Self {
        Self(row: row + rows, column: column + columns)
    }

    var neighbors: [Self] {
        [offset(-1, 0), offset(1, 0), offset(0, -1), offset(0, 1)]
    }
}
