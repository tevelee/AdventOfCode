import Collections
import Utils

public final class AoC_2025_Day12: Puzzle {
    private let shapes: [Shape]
    private let regions: [Region]

    public init(_ input: Input) throws {
        var paragraphs = try Array(input.wholeInput.paragraphs)
        let regionLines = paragraphs.removeLast()
        let indexedShapes = try paragraphs.map { lines -> (Int, Shape) in
            guard let label = lines.first, label.last == ":", let id = Int(label.dropLast()) else { throw ParseError() }
            let diagram = lines.dropFirst()
            guard diagram.count == 3, diagram.allSatisfy({ $0.count == 3 }) else { throw ParseError() }
            let cells = diagram.enumerated().flatMap { y, row in
                row.enumerated().compactMap { x, tile in tile == "#" ? Cell(x: x, y: y) : nil }
            }
            guard !cells.isEmpty else { throw ParseError() }
            return (id, Shape(cells: cells))
        }.sorted { $0.0 < $1.0 }
        guard indexedShapes.enumerated().allSatisfy({ $0.offset == $0.element.0 }) else { throw ParseError() }
        shapes = indexedShapes.map(\.1)
        let shapeCount = shapes.count
        regions = try regionLines.map { line in
            let (dimensions, quantities) = try line.split(":").elements()
            let (width, height): (Int, Int) = try dimensions.integers.elements()
            let counts = quantities.integers
            guard counts.count == shapeCount else { throw ParseError() }
            return Region(width: width, height: height, counts: counts)
        }
    }

    public func solvePart1() -> Int {
        regions.count { $0.fits(shapes) }
    }
}

private struct Cell: Hashable {
    let x, y: Int
}

private struct Shape {
    let cells: [Cell]
    let orientations: [[Cell]]

    init(cells: [Cell]) {
        self.cells = cells
        var rotated = cells
        var unique: Set<Set<Cell>> = []
        var orientations: [[Cell]] = []
        for _ in 0..<4 {
            for sign in [1, -1] {
                let left = rotated.minValue { sign * $0.x }!
                let top = rotated.minValue(of: \.y)!
                let normalized = rotated.map { Cell(x: sign * $0.x - left, y: $0.y - top) }
                if unique.insert(Set(normalized)).inserted { orientations.append(normalized) }
            }
            rotated = rotated.map { Cell(x: -$0.y, y: $0.x) }
        }
        self.orientations = orientations
    }

    func placements(width: Int, height: Int) -> [[Int]] {
        orientations.flatMap { cells -> [[Int]] in
            let shapeWidth = cells.maxValue(of: \.x)! + 1
            let shapeHeight = cells.maxValue(of: \.y)! + 1
            guard shapeWidth <= width, shapeHeight <= height else { return [] }
            return (0...height - shapeHeight).flatMap { y in
                (0...width - shapeWidth).map { x in
                    cells.map { (y + $0.y) * width + x + $0.x }
                }
            }
        }
    }
}

private struct Region {
    let width, height: Int
    let counts: [Int]

    func fits(_ shapes: [Shape]) -> Bool {
        let required = zip(shapes, counts).reduce(0) { $0 + $1.0.cells.count * $1.1 }
        guard required <= width * height else { return false }
        if (width / 3) * (height / 3) >= counts.sum() { return true }

        let placements = shapes.enumerated().map { id, shape in
            counts[id] == 0 ? [] : shape.placements(width: width, height: height)
        }
        let shapeOrder = counts.indices.filter { counts[$0] > 0 }.sorted {
            placements[$0].count * counts[$1] < placements[$1].count * counts[$0]
        }
        let presents = shapeOrder.flatMap { Array(repeating: $0, count: counts[$0]) }
        // Each candidate is a placement of one present. Choosing it eliminates
        // every other placement that would occupy one of the same tiles.
        let footprints = placements.flatMap { $0 }
        var placementsOnTile = Array(repeating: BitSet(), count: width * height)
        for (index, cells) in footprints.enumerated() {
            for tile in cells { placementsOnTile[tile].insert(index) }
        }
        let conflicts = footprints.map { cells in
            cells.reduce(into: BitSet()) { $0.formUnion(placementsOnTile[$1]) }
        }
        var firstID = 0
        let shapePlacements = placements.map { options in
            defer { firstID += options.count }
            return firstID..<firstID + options.count
        }
        func pack(_ present: Int, startingAt firstPlacement: Int, available: BitSet) -> Bool {
            if present == presents.count { return true }
            let shape = presents[present]
            let sameShapeNext = present + 1 < presents.count && presents[present + 1] == shape
            let ids = shapePlacements[shape]
            for id in available.intersection(max(firstPlacement, ids.lowerBound)..<ids.upperBound) {
                if present + 1 == presents.count { return true }
                let remaining = available.subtracting(conflicts[id])
                // Identical presents may be tried in increasing placement order.
                if pack(present + 1, startingAt: sameShapeNext ? id + 1 : 0, available: remaining) { return true }
            }
            return false
        }
        return pack(0, startingAt: 0, available: BitSet(0..<footprints.count))
    }
}
