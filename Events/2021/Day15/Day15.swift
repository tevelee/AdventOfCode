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

        // A step adds at most nine risk, so visit the next few risk levels in order.
        var frontier = [0: [entrance]]
        var reached = Array(repeating: false, count: cave.vertexCount)
        reached[0] = true
        var totalRisk = 0
        while !frontier.isEmpty {
            for position in frontier.removeValue(forKey: totalRisk) ?? [] {
                if position == exit { return totalRisk }
                for edge in cave.outgoingEdges(of: position) {
                    let neighbor = edge.destination
                    let index = neighbor.y * cave.width + neighbor.x
                    // Entering this cell costs the same from every side. Its first visit is cheapest.
                    guard !reached[index] else { continue }
                    reached[index] = true
                    frontier[totalRisk + risk(at: neighbor), default: []].append(neighbor)
                }
            }
            totalRisk += 1
        }
        return 0
    }
}
