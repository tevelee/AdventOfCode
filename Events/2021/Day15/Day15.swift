import Graphs

public final class AoC_2021_Day15 {
    private let riskLevels: [[Int]]

    public convenience init(_ input: Input) throws {
        self.init(try input.wholeInput)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ contents: String) {
        riskLevels = contents.lines.map { $0.compactMap(\.wholeNumberValue) }
    }

    public func solvePart1() -> Int {
        lowestTotalRisk(tilesPerSide: 1)
    }

    public func solvePart2() -> Int {
        lowestTotalRisk(tilesPerSide: 5)
    }

    private func lowestTotalRisk(tilesPerSide: Int) -> Int {
        guard let width = riskLevels.first?.count, width > 0 else { return 0 }
        let height = riskLevels.count
        let cave = GridGraph(width: width * tilesPerSide, height: height * tilesPerSide)
        let entrance = GridGraph.Vertex(x: 0, y: 0)
        let exit = GridGraph.Vertex(x: cave.width - 1, y: cave.height - 1)

        func risk(at location: GridGraph.Vertex) -> Int {
            let base = riskLevels[location.y % height][location.x % width]
            let tileOffset = location.x / width + location.y / height
            return (base + tileOffset - 1) % 9 + 1
        }

        let path = cave.shortestPath(from: entrance, to: exit, using: .dijkstra(
            weight: .init { edge, _ in UInt(risk(at: edge.destination)) }
        ))
        return path?.edges.sum { risk(at: $0.destination) } ?? 0
    }
}
