import Graphs
import Utils

public final class AoC_2017_Day14 {
    private let rows: [[Bool]]
    private lazy var regions: ConnectedComponentsResult<GridGraph.Vertex> = {
        let disk = GridGraph(covering: rows).filterVertices { [rows] in rows[$0.y][$0.x] }
        return disk.connectedComponents(using: .unionFind())
    }()

    public init(_ input: Input) throws {
        let key = try input.wholeInput.trimmingCharacters(in: .whitespacesAndNewlines)
        rows = (0..<128).map { row in
            KnotHash.bytes(for: "\(key)-\(row)").flatMap { byte in
                (0..<8).reversed().map { bit in byte & (1 << bit) != 0 }
            }
        }
    }

    package func usedSquares(row: Int) -> String {
        String(rows[row].map { $0 ? "#" : "." } as [Character])
    }

    package func region(containing square: SIMD2<Int>) -> Set<SIMD2<Int>> {
        let region = regions.component(containing: .init(x: square.x, y: square.y)) ?? []
        return Set(region.map { SIMD2($0.x, $0.y) })
    }

    public func solvePart1() -> Int { rows.sum { $0.count(where: { $0 }) } }
    public func solvePart2() -> Int { regions.componentCount }
}
