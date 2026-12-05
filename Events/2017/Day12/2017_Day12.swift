import Graphs
import Utils

public final class AoC_2017_Day12 {
    private let groupSize: Int
    private let groupCount: Int

    public init(_ input: Input) throws {
        let pipes = try input.wholeInput.lines.map(\.integers)
        var network = AdjacencyList()
        let vertices = Dictionary(uniqueKeysWithValues: Set(pipes.joined()).map { ($0, network.addVertex()) })
        for pipe in pipes {
            guard let source = pipe.first else { throw ParseError() }
            for neighbor in pipe.dropFirst() where source <= neighbor {
                network.addEdge(from: vertices[source]!, to: vertices[neighbor]!)
            }
        }
        let groups = network.connectedComponents(using: .unionFind())
        groupSize = vertices[0].flatMap { groups.component(containing: $0)?.count } ?? 0
        groupCount = groups.componentCount
    }

    public func solvePart1() -> Int { groupSize }
    public func solvePart2() -> Int { groupCount }
}
