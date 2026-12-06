import Utils

private typealias Plot = SIMD2<Int>
private let directions: [Plot] = [Plot(-1, 0), Plot(1, 0), Plot(0, -1), Plot(0, 1)]

public final class AoC_2023_Day21: Puzzle {
    private let garden: [[Bool]]
    private let start: Plot

    public init(_ input: Input) throws {
        let rows: [[Character]] = try input.wholeInput.lines.map(Array.init)
        guard let width = rows.first?.count, rows.allSatisfy({ $0.count == width }),
              let row = rows.firstIndex(where: { $0.contains("S") }),
              let column = rows[row].firstIndex(of: "S") else { throw ParseError() }
        start = Plot(column, row)
        garden = rows.map { $0.map { $0 != "#" } }
    }

    public func solvePart1(steps: Int) -> Int {
        exactCount(steps: steps) { plot in
            garden.indices.contains(plot.y) && garden[plot.y].indices.contains(plot.x) && garden[plot.y][plot.x]
        }
    }

    public func solvePart2(steps: Int) -> Int {
        let side = garden.count
        if garden[0].count == side {
            // Try a few tile rings before falling back to an exact walk.
            for radius in 1...3 where steps > (radius + 1) * side {
                let patch = GardenPatch(garden: garden, start: start, radius: radius)
                if let count = patch.repeatingCount(steps: steps) { return count }
            }
        }
        return exactCount(steps: steps) { plot in
            garden[nonNegativeModulo(of: plot.y, by: garden.count)][nonNegativeModulo(of: plot.x, by: garden[0].count)]
        }
    }

    private func exactCount(steps: Int, isOpen: (Plot) -> Bool) -> Int {
        guard steps > 0 else { return 1 }
        var previous: Set<Plot> = [start]
        var frontier = Set(directions.map { start &+ $0 }.filter(isOpen))
        guard !frontier.isEmpty else { return 0 }
        var count = steps.isMultiple(of: 2) ? 1 : 0
        for distance in 1...steps {
            // A back-and-forth step lets us revisit any plot with the requested parity.
            if (steps - distance).isMultiple(of: 2) { count += frontier.count }
            if distance == steps { break }
            var next: Set<Plot> = []
            for plot in frontier {
                for direction in directions {
                    let neighbor = plot &+ direction
                    // Adjacent plots lie on successive BFS layers, so only the preceding layer can lead back.
                    if !previous.contains(neighbor) && isOpen(neighbor) { next.insert(neighbor) }
                }
            }
            if next.isEmpty { break }
            previous = frontier
            frontier = next
        }
        return count
    }
}

/// A square of repeated tiles, surrounded by one extra ring to verify how distances extend.
private struct GardenPatch {
    let side: Int
    let radius: Int
    let stride: Int
    let distances: [Int]

    init(garden: [[Bool]], start: Plot, radius: Int) {
        self.radius = radius
        side = garden.count
        let width = (2 * radius + 3) * side
        stride = width + 2
        let rock = -2, unvisited = -1
        let border = Array(repeating: rock, count: stride)
        let rows = garden.map { row in [rock] + (0..<width).map { row[$0 % row.count] ? unvisited : rock } + [rock] }
        var distances = border
        for y in 0..<width { distances.append(contentsOf: rows[y % side]) }
        distances.append(contentsOf: border)

        let center = (radius + 1) * side + 1
        let origin = (center + start.y) * stride + center + start.x
        var queue = [origin]
        distances[origin] = 0
        var head = 0
        let offsets = [-1, 1, -stride, stride]
        while head < queue.count {
            let plot = queue[head]
            head += 1
            for offset in offsets {
                let neighbor = plot + offset
                if distances[neighbor] == unvisited {
                    distances[neighbor] = distances[plot] + 1
                    queue.append(neighbor)
                }
            }
        }
        self.distances = distances
    }

    func repeatingCount(steps: Int) -> Int? {
        // If the entire outer ring is a translated copy, every edge of the infinite extension
        // already occurs in this patch. Distances differ by at most one across each open edge,
        // and every reachable plot except the start has a neighbor one step nearer to it.
        let ring = radius + 1
        for y in -ring...ring {
            for x in -ring...ring where abs(x) == ring || abs(y) == ring {
                let innerX = min(radius, max(-radius, x))
                let innerY = min(radius, max(-radius, y))
                let extraSteps = (abs(x - innerX) + abs(y - innerY)) * side
                for row in 0..<side {
                    let outer = rowStart(tileX: x, tileY: y, row: row)
                    let inner = rowStart(tileX: innerX, tileY: innerY, row: row)
                    for column in 0..<side {
                        let distance = distances[inner + column]
                        let expected = distance < 0 ? distance : distance + extraSteps
                        if distances[outer + column] != expected { return nil }
                    }
                }
            }
        }

        guard steps == 0 || distances.contains(1) else { return 0 }
        var total = 0
        for y in -radius...radius {
            for x in -radius...radius {
                let axes = (abs(x) == radius ? 1 : 0) + (abs(y) == radius ? 1 : 0)
                for row in 0..<side {
                    let start = rowStart(tileX: x, tileY: y, row: row)
                    for distance in distances[start..<start + side] where distance >= 0 && distance <= steps {
                        total += copies(within: steps - distance, extendingAlong: axes)
                    }
                }
            }
        }
        return total
    }

    private func rowStart(tileX: Int, tileY: Int, row: Int) -> Int {
        ((tileY + radius + 1) * side + row + 1) * stride + (tileX + radius + 1) * side + 1
    }

    private func copies(within remaining: Int, extendingAlong axes: Int) -> Int {
        if axes == 0 { return remaining.isMultiple(of: 2) ? 1 : 0 }
        let lastLayer = remaining / side
        // An edge tile extends into a ray (one copy per layer). A corner extends into
        // a quadrant (1, 2, 3, … copies). Keep only layers matching the step parity.
        if side.isMultiple(of: 2) {
            guard remaining.isMultiple(of: 2) else { return 0 }
            let layers = lastLayer + 1
            if axes == 1 { return layers }
            return layers.isMultiple(of: 2) ? (layers / 2) * (layers + 1) : layers * (layers / 2 + 1)
        }
        let firstLayer = remaining % 2
        guard firstLayer <= lastLayer else { return 0 }
        let layers = (lastLayer - firstLayer) / 2 + 1
        return axes == 1 ? layers : layers * (layers + firstLayer)
    }
}
