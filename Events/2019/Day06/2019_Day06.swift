import Graphs
import Utils

public final class AoC_2019_Day6 {
    private let satellites: [String: [String]]
    private let parent: [String: String]

    public init(_ input: Input) throws {
        let orbits = try input.wholeInput.lines.map { line -> (center: String, moon: String) in
            let (center, moon) = try line.split(separator: ")").elements()
            return (String(center), String(moon))
        }
        satellites = Dictionary(grouping: orbits, by: \.center).mapValues { $0.map(\.moon) }
        parent = Dictionary(uniqueKeysWithValues: orbits.map { ($0.moon, $0.center) })
    }

    public func solvePart1() -> Int {
        let orbits = LazyIncidenceGraph { [satellites] (center: String) in satellites[center, default: []] }
        return orbits.unweightedDistances(from: "COM").values.sum()
    }

    public func solvePart2() -> Int {
        guard let start = parent["YOU"], let finish = parent["SAN"] else { return 0 }
        let transfers = LazyIncidenceGraph { [satellites, parent] (body: String) in
            satellites[body, default: []] + [parent[body]].compactMap { $0 }
        }
        return transfers.unweightedDistances(from: start)[finish] ?? 0
    }
}
