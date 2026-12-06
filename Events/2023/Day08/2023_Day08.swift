import Graphs
import Utils

public final class AoC_2023_Day8: Puzzle {
    private let instructions: [Direction]
    private let routes: [String: (left: String, right: String)]

    public init(_ input: Input) throws {
        let (instructions, network) = try input.wholeInput.paragraphs.elements()
        self.instructions = try instructions.joined().map { symbol in
            guard let direction = Direction(rawValue: symbol) else {
                throw ParseError("Unknown navigation instruction: \(symbol)")
            }
            return direction
        }
        guard !self.instructions.isEmpty else { throw ParseError("Missing navigation instructions") }
        let route = /(?<origin>.*?) = \((?<left>.*?), (?<right>.*?)\)/
        self.routes = Dictionary(uniqueKeysWithValues: network.compactMap { line in
            guard let match = line.firstMatch(of: route)?.output else {
                return nil
            }
            return (String(match.origin), (String(match.left), String(match.right)))
        })
    }

    public func solvePart1() -> Int {
        arrivalSchedule(from: "AAA", to: { $0 == "ZZZ" }).first(onOrAfter: 0) ?? 0
    }

    public func solvePart2() -> Int {
        let arrivals = routes.keys.filter { $0.last == "A" }.map { start in
            arrivalSchedule(from: start, to: { $0.last == "Z" })
        }
        return arrivals.reduce { $0.intersection($1) }?.first(onOrAfter: 0) ?? 0
    }

    private enum Direction: Character {
        case left = "L", right = "R"
    }

    private func arrivalSchedule(from start: String, to isDestination: (String) -> Bool) -> EventSchedule {
        var arrivals: [Int] = []
        var step = 0
        // After a full pass through the instructions, the node alone determines the next pass.
        let passes = Orbit(from: start) { origin in
            var node = origin
            for direction in instructions {
                if isDestination(node) { arrivals.append(step) }
                let route = routes[node]!
                node = direction == .left ? route.left : route.right
                step += 1
            }
            return node
        }
        let cycleStart = passes.cycleStart * instructions.count
        let period = passes.period * instructions.count
        return EventSchedule(hits: arrivals, repeatingFrom: cycleStart, period: period)
    }
}
