import Utils

public final class AoC_2017_Day21 {
    private typealias Tile = [[Character]]
    private let rules: [Tile: Tile]
    private static let seed = [Array(".#."), Array("..#"), Array("###")]

    public init(_ input: Input) throws {
        var rules: [Tile: Tile] = [:]
        for line in try input.wholeInput.lines {
            let (source, output) = try line.components(separatedBy: " => ").map { pattern in
                pattern.split(separator: "/").map(Array.init)
            }.elements()
            var rotated = source
            for _ in 0..<4 {
                rules[rotated] = output
                rules[Array(rotated.reversed())] = output
                rotated = rotated.rotatedClockwise()
            }
        }
        self.rules = rules
    }

    private func blocks(_ grid: Tile, size: Int) -> [Tile] {
        stride(from: 0, to: grid.count, by: size).flatMap { y in
            stride(from: 0, to: grid.count, by: size).map { x in
                grid[y..<y + size].map { Array($0[x..<x + size]) }
            }
        }
    }

    private func enhance(_ grid: Tile) -> Tile {
        let size = grid.count.isMultiple(of: 2) ? 2 : 3
        let enhanced = blocks(grid, size: size).map { rules[$0]! }
        let across = grid.count / size
        return (0..<across).flatMap { y in
            (0...size).map { row in
                enhanced[y * across..<(y + 1) * across].flatMap { $0[row] }
            }
        }
    }

    private func litPixels(after rounds: Int) -> Int {
        var tiles = [Self.seed: 1]
        var expansions: [Tile: [Tile]] = [:]
        for _ in 0..<(rounds / 3) {
            tiles = tiles.distributingCounts { tile in
                if let cached = expansions[tile] { return cached }
                let result = blocks(enhance(enhance(enhance(tile))), size: 3)
                expansions[tile] = result
                return result
            }
        }
        return tiles.sum { tile, count in
            let final = (0..<(rounds % 3)).reduce(tile) { grid, _ in enhance(grid) }
            return count * final.joined().count { $0 == "#" }
        }
    }

    public func solvePart1(iterations: Int) -> Int { litPixels(after: iterations) }
    public func solvePart2(iterations: Int) -> Int { litPixels(after: iterations) }
}
