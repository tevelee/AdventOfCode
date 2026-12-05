import Collections
import Graphs
import Utils

public final class AoC_2025_Day8 {
    private let boxes: [JunctionBox]

    public init(_ input: Input) throws {
        boxes = try input.wholeInput.lines.map { line in
            let (x, y, z) = try line.integers.elements()
            return JunctionBox(x: x, y: y, z: z)
        }
    }

    private lazy var cables: Heap<Cable> = {
        var pairs: [Cable] = []
        for first in boxes.indices {
            for second in boxes.indices.dropFirst(first + 1) {
                pairs.append(Cable(first: first, second: second, lengthSquared: boxes[first].squaredDistance(to: boxes[second])))
            }
        }
        return Heap(pairs)
    }()

    public func solvePart1(until limit: Int) -> Int {
        var remaining = cables
        var circuits = Circuits(boxCount: boxes.count)
        for _ in 0..<max(0, limit) {
            guard let cable = remaining.popMin() else { break }
            circuits.connect(cable)
        }
        return circuits.graph.connectedComponents(using: .unionFind()).components.map(\.count).max(count: 3).product()
    }

    public func solvePart2() -> Int {
        guard boxes.count > 1 else { return 0 }
        var remaining = cables
        var circuits = Circuits(boxCount: boxes.count)
        // Once the nearest cables span all boxes, longer cables cannot affect
        // the answer. Grow the prefix until it contains a spanning tree.
        var prefixLength = boxes.count - 1
        while !remaining.isEmpty {
            while circuits.cables.count < prefixLength, let cable = remaining.popMin() {
                circuits.connect(cable)
            }
            if let last = circuits.lastSpanningCable {
                return boxes[last.first].x * boxes[last.second].x
            }
            prefixLength *= 2
        }
        return 0
    }
}

private struct Circuits {
    var graph = AdjacencyList()
    private var vertices: [OrderedVertexStorage.Vertex] = []
    private(set) var cables: [Cable] = []

    init(boxCount: Int) {
        for _ in 0..<boxCount { vertices.append(graph.addVertex()) }
    }

    mutating func connect(_ cable: Cable) {
        graph.addEdge(from: vertices[cable.first], to: vertices[cable.second]) { $0[CableOrder.self] = cables.count }
        cables.append(cable)
    }

    var lastSpanningCable: Cable? {
        let tree = graph.minimumSpanningTree(using: .kruskal(weight: .init { edge, graph in graph[edge][CableOrder.self] }))
        guard tree.edgeCount == vertices.count - 1 else { return nil }
        return tree.edges.map { graph[$0][CableOrder.self] }.max().map { cables[$0] }
    }

    private enum CableOrder: EdgeProperty {
        static let defaultValue = 0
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
