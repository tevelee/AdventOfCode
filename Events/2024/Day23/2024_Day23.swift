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
        let network = LazyIncidenceGraph { [connections] in connections[$0, default: []] }
            .withVertices(connections.keys)
        return network.findCliques().maximumCliques.map { $0.sorted() }
            .min { $0.lexicographicallyPrecedes($1) }?.joined(separator: ",") ?? ""
    }
}
