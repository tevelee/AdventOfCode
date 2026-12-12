import Utils

public final class AoC_2023_Day16: Puzzle {
    private let width, height: Int
    private let exits: [BeamExits]

    public init(_ input: Input) throws {
        let tiles: [[Character]] = try input.wholeInput.lines.map(Array.init)
        guard let width = tiles.first?.count, width > 0,
              tiles.allSatisfy({ $0.count == width }) else { throw ParseError() }
        self.width = width
        height = tiles.count

        // Every beam entering a tile in the same direction has the same exits.
        var exits: [BeamExits] = []
        for (row, line) in tiles.enumerated() {
            for (column, tile) in line.enumerated() {
                func nextBeam(heading: Heading) -> Beam? {
                    let x = column + heading.dx, y = row + heading.dy
                    guard (0..<width).contains(x), tiles.indices.contains(y) else { return nil }
                    return Beam(at: y * width + x, heading: heading)
                }
                for heading in Heading.allCases {
                    let (first, second) = heading.leaving(tile)
                    exits.append(BeamExits(first: nextBeam(heading: first), second: second.flatMap(nextBeam)))
                }
            }
        }
        self.exits = exits
    }

    public func solvePart1() -> Int {
        energizedTiles(from: Beam(at: 0, heading: .right))
    }

    public func solvePart2() -> Int {
        var largest = 0
        for column in 0..<width {
            largest = max(largest, energizedTiles(from: Beam(at: column, heading: .down)))
            largest = max(largest, energizedTiles(from: Beam(at: (height - 1) * width + column, heading: .up)))
        }
        for row in 0..<height {
            largest = max(largest, energizedTiles(from: Beam(at: row * width, heading: .right)))
            largest = max(largest, energizedTiles(from: Beam(at: row * width + width - 1, heading: .left)))
        }
        return largest
    }

    private func energizedTiles(from entry: Beam) -> Int {
        var visited = Array(repeating: false, count: exits.count)
        var energized = Array(repeating: false, count: width * height)
        var count = 0
        var pending = [entry]
        while let beam = pending.popLast() {
            guard !visited[beam.index] else { continue }
            visited[beam.index] = true
            if !energized[beam.tile] {
                energized[beam.tile] = true
                count += 1
            }
            if let first = exits[beam.index].first { pending.append(first) }
            if let second = exits[beam.index].second { pending.append(second) }
        }
        return count
    }
}

private struct Beam {
    let index: Int
    var tile: Int { index / Heading.count }

    init(at tile: Int, heading: Heading) {
        index = tile * Heading.count + heading.rawValue
    }
}

private struct BeamExits {
    let first, second: Beam?
}

private enum Heading: Int, CaseIterable {
    case up, down, left, right
    static let count = Self.allCases.count

    var dx: Int { self == .left ? -1 : self == .right ? 1 : 0 }
    var dy: Int { self == .up ? -1 : self == .down ? 1 : 0 }

    func leaving(_ tile: Character) -> (Self, Self?) {
        switch (tile, self) {
            case ("|", .left), ("|", .right): (.up, .down)
            case ("-", .up), ("-", .down): (.left, .right)
            case ("/", .up), (#"\"#, .down): (.right, nil)
            case ("/", .down), (#"\"#, .up): (.left, nil)
            case ("/", .left), (#"\"#, .right): (.down, nil)
            case ("/", .right), (#"\"#, .left): (.up, nil)
            default: (self, nil)
        }
    }
}
