import Graphs
import Utils

public final class AoC_2022_Day16 {
    private let routes: [String: [Route]]

    public init(_ input: Input) throws {
        let valves = try input.wholeInput.lines.map(Valve.init)
        let tunnels = Dictionary(uniqueKeysWithValues: valves.map { ($0.name, $0.connections) })
        let graph = LazyIncidenceGraph { (name: String) in tunnels[name, default: []] }
        let productive = valves.filter { $0.flowRate > 0 }.sorted { $0.flowRate > $1.flowRate }

        var routes: [String: [Route]] = [:]
        for source in Set(productive.map(\.name)).union(["AA"]) {
            let distances = Dictionary(uniqueKeysWithValues: graph.search(from: source, using: .bfs()).map {
                ($0.currentVertex, Int($0.depth()))
            })
            routes[source] = productive.compactMap { valve in
                distances[valve.name].map { Route(valve: valve, minutesToOpen: $0 + 1) }
            }
        }
        self.routes = routes
    }

    public func solvePart1() -> Int {
        bestPressureByOpenedValves(in: 30).values.max() ?? 0
    }

    public func solvePart2() -> Int {
        let plans = bestPressureByOpenedValves(in: 26).sorted { $0.value > $1.value }
        var best = 0
        for (index, person) in plans.enumerated() {
            if person.value * 2 <= best { break }
            for elephant in plans[index...] {
                let pressure = person.value + elephant.value
                if pressure <= best { break }
                if person.key.isDisjoint(with: elephant.key) {
                    best = pressure
                    break
                }
            }
        }
        return best
    }

    private func bestPressureByOpenedValves(in minutes: Int) -> [Set<String>: Int] {
        var bestByOpenedValves: [Set<String>: Int] = [:]
        var bestByState: [State: Int] = [:]

        func explore(_ state: State, pressure: Int) {
            guard pressure > bestByState[state, default: -1] else { return }
            bestByState[state] = pressure
            bestByOpenedValves[state.opened] = max(bestByOpenedValves[state.opened, default: 0], pressure)

            for route in routes[state.position, default: []] where !state.opened.contains(route.valve.name) {
                let remaining = state.minutesRemaining - route.minutesToOpen
                guard remaining > 0 else { continue }
                let next = State(position: route.valve.name, minutesRemaining: remaining, opened: state.opened.union([route.valve.name]))
                explore(next, pressure: pressure + remaining * route.valve.flowRate)
            }
        }

        explore(State(position: "AA", minutesRemaining: minutes, opened: []), pressure: 0)
        return bestByOpenedValves
    }
}

private struct State: Hashable {
    let position: String
    let minutesRemaining: Int
    let opened: Set<String>
}

private struct Route {
    let valve: Valve
    let minutesToOpen: Int
}

private struct Valve {
    let name: String
    let flowRate: Int
    let connections: [String]

    init(_ line: String) throws {
        guard let output = line.wholeMatch(of: /Valve (?<name>\w+) has flow rate=(?<rate>\d+); (tunnels lead to valves|tunnel leads to valve) (?<connections>.*)/)?.output,
              let rate = Int(output.rate) else { throw ParseError() }
        name = String(output.name)
        flowRate = rate
        connections = output.connections.split(separator: ", ").map(String.init)
    }
}

private struct ParseError: Error {}
