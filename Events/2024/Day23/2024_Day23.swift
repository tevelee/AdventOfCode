import Graphs
import Utils

public final class AoC_2024_Day23: Puzzle {
    private let connections: [String: Set<String>]

    public init(_ input: Input) throws {
        var connections: [String: Set<String>] = [:]
        for line in try input.wholeInput.lines {
            let (origin, destination) = try line.components(separatedBy: "-").elements()
            connections[origin, default: []].insert(destination)
            connections[destination, default: []].insert(origin)
        }
        self.connections = connections
    }

    public func solvePart1() -> Int {
        var count = 0
        for (first, neighbors) in connections {
            for second in neighbors where first < second {
                for third in neighbors.intersection(connections[second]!) where second < third {
                    if first.hasPrefix("t") || second.hasPrefix("t") || third.hasPrefix("t") { count += 1 }
                }
            }
        }
        return count
    }

    public func solvePart2() -> String {
        var graph = AdjacencyList()
        let vertices = connections.mapValues { _ in graph.addVertex() }
        let names = Dictionary(uniqueKeysWithValues: vertices.map { ($0.value, $0.key) })
        for (computer, neighbors) in connections {
            for neighbor in neighbors where neighbor != computer {
                graph.addEdge(from: vertices[computer]!, to: vertices[neighbor]!)
            }
        }
        let parties = graph.findCliques(using: .bronKerbosch())
        let largest = parties.cliques(ofSize: parties.maximalCliqueSize)
        return largest.map { $0.map { names[$0]! }.sorted() }
            .min { $0.lexicographicallyPrecedes($1) }?.joined(separator: ",") ?? ""
    }
}
