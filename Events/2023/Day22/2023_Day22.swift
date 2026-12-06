import Graphs
import Utils

public final class AoC_2023_Day22: Puzzle {
    private typealias BrickID = OrderedVertexStorage.Vertex
    private var supports = AdjacencyList()

    public init(_ input: Input) throws {
        let bricks = try input.wholeInput.lines.map(Brick.init).sorted(by: \.bottom)
        var surface: [Column: (height: Int, brick: BrickID)] = [:]
        for brick in bricks {
            let footprint = brick.footprint
            let contacts = footprint.compactMap { surface[$0] }
            let landingHeight = contacts.map(\.height).max() ?? 0
            let supporters = Set(contacts.filter { $0.height == landingHeight }.map(\.brick))
            let settled = supports.addVertex()
            for supporter in supporters {
                supports.addEdge(from: supporter, to: settled)
            }
            for column in footprint {
                surface[column] = (landingHeight + brick.height, settled)
            }
        }
    }

    public func solvePart1() -> Int {
        supports.vertices().count { brick in
            bricksResting(on: brick).allSatisfy { supports.inDegree(of: $0) > 1 }
        }
    }

    public func solvePart2() -> Int {
        supports.vertices().sum { numberThatFall(afterRemoving: $0) }
    }

    private func bricksResting(on brick: BrickID) -> [BrickID] {
        supports.outgoingEdges(of: brick).compactMap(supports.destination)
    }

    private func numberThatFall(afterRemoving brick: BrickID) -> Int {
        var fallen = [brick]
        var lostSupports: [BrickID: Int] = [:]
        var next = 0
        while next < fallen.count {
            for above in bricksResting(on: fallen[next]) {
                lostSupports[above, default: 0] += 1
                if lostSupports[above] == supports.inDegree(of: above) {
                    fallen.append(above)
                }
            }
            next += 1
        }
        return fallen.count - 1
    }
}

private struct Column: Hashable {
    let x, y: Int
}

private struct Brick {
    let bottom, height: Int
    let footprint: [Column]

    init(_ line: String) throws {
        let (start, end) = try line.split("~").elements()
        let (x1, y1, z1) = try start.integers.elements()
        let (x2, y2, z2) = try end.integers.elements()
        bottom = min(z1, z2)
        height = abs(z1 - z2) + 1
        footprint = (min(x1, x2)...max(x1, x2)).flatMap { x in
            (min(y1, y2)...max(y1, y2)).map { Column(x: x, y: $0) }
        }
    }
}
