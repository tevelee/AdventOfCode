import Graphs
import Utils

public final class AoC_2019_Day24 {
    private typealias Tile = GridGraph.Vertex
    private static var center: Tile { Tile(x: 2, y: 2) }
    private let bugs: Set<Tile>
    private let directions: [GridDirection] = [.up, .right, .down, .left]

    public init(_ input: Input) throws {
        bugs = Set(try input.wholeInput.lines.enumerated().flatMap { y, row in
            row.enumerated().compactMap { x, tile in tile == "#" ? Tile(x: x, y: y) : nil }
        })
    }

    private func nextGeneration<Cell: Hashable>(of bugs: Set<Cell>, neighbors: (Cell) -> [Cell]) -> Set<Cell> {
        var adjacent: [Cell: Int] = [:]
        for bug in bugs {
            for next in neighbors(bug) { adjacent[next, default: 0] += 1 }
        }
        return Set(adjacent.compactMap { cell, count in
            count == 1 || (count == 2 && !bugs.contains(cell)) ? cell : nil
        })
    }

    private func onGrid(_ tile: Tile) -> Bool { (0..<5).contains(tile.x) && (0..<5).contains(tile.y) }

    public func solvePart1() -> Int {
        var layout = bugs, seen: Set<Set<Tile>> = []
        while seen.insert(layout).inserted {
            layout = nextGeneration(of: layout) { tile in directions.map { tile.moved($0) }.filter(onGrid) }
        }
        return layout.sum { 1 << (5 * $0.y + $0.x) }
    }

    private struct Cell: Hashable {
        let tile: Tile
        let depth: Int
    }

    private lazy var recursiveNeighbors: [Tile: [Cell]] = {
        let tiles = GridGraph(width: 5, height: 5).vertices().filter { $0 != Self.center }
        return Dictionary(uniqueKeysWithValues: tiles.map { tile in
            let neighbors = directions.flatMap { direction -> [Cell] in
                let next = tile.moved(direction)
                if next == Self.center {
                    // Moving into the center enters the whole near edge of the inner grid.
                    return tiles.filter { !onGrid($0.moved(direction, by: -1)) }.map { Cell(tile: $0, depth: 1) }
                }
                if !onGrid(next) { return [Cell(tile: Self.center.moved(direction), depth: -1)] }
                return [Cell(tile: next, depth: 0)]
            }
            return (tile, neighbors)
        })
    }()

    public func solvePart2(minutes: Int) -> Int {
        var swarm = Set(bugs.filter { $0 != Self.center }.map { Cell(tile: $0, depth: 0) })
        let neighbors = recursiveNeighbors
        for _ in 0..<minutes {
            swarm = nextGeneration(of: swarm) { cell in
                neighbors[cell.tile, default: []].map { Cell(tile: $0.tile, depth: cell.depth + $0.depth) }
            }
        }
        return swarm.count
    }
}
