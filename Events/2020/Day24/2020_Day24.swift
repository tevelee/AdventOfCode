import Utils

public final class AoC_2020_Day24 {
    // Axial coordinates use two of the three axes of a hexagonal grid.
    private typealias Tile = SIMD2<Int>
    private static let offsets: [String: Tile] = [
        "e": Tile(1, 0), "se": Tile(0, 1), "sw": Tile(-1, 1),
        "w": Tile(-1, 0), "nw": Tile(0, -1), "ne": Tile(1, -1),
    ]
    private let input: Input

    public init(_ input: Input) { self.input = input }

    private func flippedTiles() async throws -> Set<Tile> {
        var black: Set<Tile> = []
        for try await line in input.lines {
            var path = line[...]
            var tile = Tile.zero
            while !path.isEmpty {
                let length = path.first == "n" || path.first == "s" ? 2 : 1
                let direction = path.prefix(length)
                guard let offset = Self.offsets[String(direction)] else { throw ParseError(line) }
                tile = tile &+ offset
                path = path[direction.endIndex...]
            }
            if black.remove(tile) == nil { black.insert(tile) }
        }
        return black
    }

    public func solvePart1() async throws -> Int { try await flippedTiles().count }

    public func solvePart2(days: Int) async throws -> Int {
        var black = try await flippedTiles()
        for _ in 0..<days {
            var neighbors: [Tile: Int] = [:]
            for tile in black {
                for step in Self.offsets.values { neighbors[tile &+ step, default: 0] += 1 }
            }
            black = Set(neighbors.compactMap { tile, count in
                count == 2 || (count == 1 && black.contains(tile)) ? tile : nil
            })
        }
        return black.count
    }
}
