import Graphs
import Utils

public final class AoC_2023_Day25: Puzzle {
    private var wiring = AdjacencyList()

    public init(_ input: Input) throws {
        var components: [String: OrderedVertexStorage.Vertex] = [:]
        func component(named name: String) -> OrderedVertexStorage.Vertex {
            if let component = components[name] { return component }
            let component = wiring.addVertex()
            components[name] = component
            return component
        }

        for line in try input.wholeInput.lines {
            let (origin, destinations) = try line.split(":").elements()
            let source = component(named: origin)
            for name in destinations.words {
                let destination = component(named: name)
                guard !wiring.adjacentVertices(of: source).contains(destination) else { continue }
                wiring.addEdge(from: source, to: destination)
                wiring.addEdge(from: destination, to: source)
            }
        }
    }

    public func solve() -> Int {
        let components = wiring.vertices()
        guard let source = components.first else { return 0 }

        // A sink on the other side of the three wires reveals the required partition.
        for sink in components.dropFirst() {
            let cut = wiring.maximumFlow(from: source, to: sink, capacity: .uniform(1.0))
            if cut.flowValue == 3 {
                return cut.sourceSideVertices.count * cut.sinkSideVertices.count
            }
        }
        return 0
    }
}
