import Graphs
import Utils

public final class AoC_2018_Day25 {
    private let points: [SIMD4<Int>]

    public init(_ input: Input) throws {
        points = try input.wholeInput.lines.map { line in
            let n = line.integers
            guard n.count == 4 else { throw ParseError() }
            return SIMD4(n[0], n[1], n[2], n[3])
        }
    }

    public func solvePart1() -> Int {
        var sky = AdjacencyList()
        let stars = points.map { _ in sky.addVertex() }
        for (i, j) in points.indices.allPairs() {
            let delta = points[i] &- points[j]
            if abs(delta.x) + abs(delta.y) + abs(delta.z) + abs(delta.w) <= 3 {
                sky.addEdge(from: stars[i], to: stars[j])
            }
        }
        return sky.connectedComponents(using: .unionFind()).componentCount
    }
}
