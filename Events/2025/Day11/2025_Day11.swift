import Collections
import Graphs
import Utils

public final class AoC_2025_Day11 {
    private let devices: OrderedSet<String>
    private let outputs: [[Int]]
    private let downstreamFirst: (Int) -> [Int]

    public init(_ input: Input) throws {
        var devices = OrderedSet<String>()
        var wiring: [Int: [Int]] = [:]
        for line in try input.wholeInput.lines {
            let (source, destinations) = try line.split(separator: ":").elements()
            let device = devices.append(String(source)).index
            wiring[device] = destinations.words.map { devices.append($0).index }
        }
        let outputs = devices.indices.map { wiring[$0, default: []] }
        self.devices = devices
        self.outputs = outputs
        let network = LazyIncidenceGraph { (device: Int) in outputs[device] }
        downstreamFirst = memoize { Array(network.search(from: $0, using: .dfs(order: .postorder))) }
    }

    public func solvePart1() -> Int {
        paths(from: "you", to: "out")
    }

    public func solvePart2() -> Int {
        paths(from: "svr", through: ["fft", "dac"], to: "out")
    }

    private func paths(from start: String, through required: Set<String> = [], to destination: String) -> Int {
        guard let source = devices.firstIndex(of: start), let outlet = devices.firstIndex(of: destination) else { return 0 }
        // On this acyclic network, every route visits its required devices in wiring order.
        let checkpoints = downstreamFirst(source).reversed().filter { required.contains(devices[$0]) }
        guard checkpoints.count == required.count else { return 0 }
        let route = [source] + checkpoints + [outlet]
        var count = 1
        for (start, end) in route.adjacentPairs() {
            count *= paths(from: start, to: end)
            if count == 0 { break }
        }
        return count
    }

    private func paths(from source: Int, to outlet: Int) -> Int {
        // Postorder visits the outputs before the device, so their counts are ready to sum.
        let order = downstreamFirst(source)
        guard let end = order.firstIndex(of: outlet) else { return 0 }
        var counts = [Int](repeating: 0, count: devices.count)
        counts[outlet] = 1
        for device in order[(end + 1)...] {
            counts[device] = outputs[device].sum { counts[$0] }
        }
        return counts[source]
    }
}
