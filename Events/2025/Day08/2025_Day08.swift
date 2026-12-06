import Collections
import Graphs
import Utils

public final class AoC_2025_Day8: Puzzle {
    private let boxes: [JunctionBox]

    public init(_ input: Input) throws {
        boxes = try input.wholeInput.lines.map { line in
            let (x, y, z) = try line.integers.elements()
            return JunctionBox(x: x, y: y, z: z)
        }
    }

    private lazy var cables = Heap(boxes.indices.allPairs().lazy.map { [boxes] first, second in
        Cable(first: first, second: second, lengthSquared: boxes[first].squaredDistance(to: boxes[second]))
    })

    public func solvePart1(until limit: Int) -> Int {
        var remaining = cables
        var circuits = DisjointSets(boxes.indices)
        for _ in 0..<max(0, limit) {
            guard let cable = remaining.popMin() else { break }
            circuits.union(cable.first, cable.second)
        }
        return circuits.componentSizes.max(count: 3).product()
    }

    public func solvePart2() -> Int {
        var remaining = cables
        var circuits = DisjointSets(boxes.indices)
        while let cable = remaining.popMin() {
            if circuits.union(cable.first, cable.second), circuits.componentCount == 1 {
                return boxes[cable.first].x * boxes[cable.second].x
            }
        }
        return 0
    }
}

private struct Cable: Comparable {
    let first, second, lengthSquared: Int

    static func < (lhs: Self, rhs: Self) -> Bool {
        (lhs.lengthSquared, lhs.first, lhs.second) < (rhs.lengthSquared, rhs.first, rhs.second)
    }
}

private struct JunctionBox {
    let x, y, z: Int

    func squaredDistance(to other: Self) -> Int {
        let dx = x - other.x, dy = y - other.y, dz = z - other.z
        return dx * dx + dy * dy + dz * dz
    }
}
