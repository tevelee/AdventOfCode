import Utils

public final class AoC_2025_Day9: Puzzle {
    private let redTiles: [Tile]

    public init(_ input: Input) throws {
        redTiles = try input.wholeInput.lines.map { line in
            let (x, y): (Int, Int) = try line.integers.elements()
            return Tile(x: x, y: y)
        }
    }

    public func solvePart1() -> Int {
        largestRectangle { _, _ in true }
    }

    public func solvePart2() -> Int {
        let floor = TheaterFloor(corners: redTiles)
        return largestRectangle(allowed: floor.containsRectangle)
    }

    private func largestRectangle(allowed: (Tile, Tile) -> Bool) -> Int {
        var largest = 0
        for (index, first) in redTiles.enumerated() {
            for second in redTiles[(index + 1)...] {
                let area = first.rectangleArea(to: second)
                if area > largest && allowed(first, second) { largest = area }
            }
        }
        return largest
    }
}

private struct Tile {
    let x, y: Int

    func rectangleArea(to oppositeCorner: Tile) -> Int {
        (abs(oppositeCorner.x - x) + 1) * (abs(oppositeCorner.y - y) + 1)
    }
}

private struct TheaterFloor {
    private let column, row: [Int: Int]
    private let exteriorCounts: [[Int]]

    init(corners: [Tile]) {
        // Between consecutive corner coordinates, every tile has the same
        // inside/outside status. Keep one representative for each nonempty gap.
        let columns = Self.coordinates(corners.map(\.x))
        let rows = Self.coordinates(corners.map(\.y))
        let column = Dictionary(uniqueKeysWithValues: columns.enumerated().map { ($1, $0) })
        let row = Dictionary(uniqueKeysWithValues: rows.enumerated().map { ($1, $0) })
        self.column = column
        self.row = row
        let boundary = corners.map { Tile(x: column[$0.x]!, y: row[$0.y]!) }
        let edges = zip(boundary, boundary.dropFirst() + boundary.prefix(1))

        var counts = [Array(repeating: 0, count: columns.count + 1)]
        for y in rows.indices {
            var onBoundary = Array(repeating: false, count: columns.count)
            var crossing = onBoundary
            for (a, b) in edges {
                if a.y == b.y {
                    if a.y == y {
                        for x in min(a.x, b.x)...max(a.x, b.x) { onBoundary[x] = true }
                    }
                } else {
                    let top = min(a.y, b.y), bottom = max(a.y, b.y)
                    if top <= y && y <= bottom { onBoundary[a.x] = true }
                    // Count just one edge at a shared corner when casting a ray.
                    if top <= y && y < bottom { crossing[a.x].toggle() }
                }
            }

            var inside = false, exteriorInRow = 0
            let above = counts[y]
            var prefix = [0]
            for x in columns.indices {
                if crossing[x] { inside.toggle() }
                if !inside && !onBoundary[x] { exteriorInRow += 1 }
                prefix.append(above[x + 1] + exteriorInRow)
            }
            counts.append(prefix)
        }
        exteriorCounts = counts
    }

    func containsRectangle(from first: Tile, to second: Tile) -> Bool {
        let left = column[min(first.x, second.x)]!, right = column[max(first.x, second.x)]! + 1
        let top = row[min(first.y, second.y)]!, bottom = row[max(first.y, second.y)]! + 1
        let outside = exteriorCounts[bottom][right] - exteriorCounts[top][right]
            - exteriorCounts[bottom][left] + exteriorCounts[top][left]
        return outside == 0
    }

    private static func coordinates(_ values: [Int]) -> [Int] {
        var result: [Int] = []
        for value in Set(values).sorted() {
            if let previous = result.last, value - previous > 1 { result.append(previous + 1) }
            result.append(value)
        }
        return result
    }
}
