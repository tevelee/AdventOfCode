import Graphs
import Utils

public final class AoC_2024_Day21: Puzzle {
    private let codes: [String]

    public init(_ input: Input) throws {
        codes = try Array(input.wholeInput.lines)
    }

    public func solvePart1() -> Int {
        solve(robots: 2)
    }

    public func solvePart2() -> Int {
        solve(robots: 25)
    }

    public func solve(robots: Int) -> Int {
        // Start at the human's keypad and pass the cost of each key press down to the next robot.
        var costs: [Transition: Int]?
        for _ in 0..<robots {
            costs = Keypad.directional.pressCosts(controlledBy: costs)
        }
        let door = Keypad.numeric.pressCosts(controlledBy: costs)
        return codes.sum { code in
            let length = Transition.typing(code).sum { door[$0]! }
            return length * (Int(code.dropLast()) ?? 0)
        }
    }
}

private struct Transition: Hashable {
    let from, to: Character

    static func typing(_ keys: some Sequence<Character>) -> [Self] {
        var current: Character = "A"
        return keys.map { key in
            defer { current = key }
            return Self(from: current, to: key)
        }
    }
}

private struct Keypad {
    static let numeric = Keypad(["789", "456", "123", " 0A"])
    static let directional = Keypad([" ^A", "<v>"])

    // All shortest command sequences for pressing one key from another.
    private let routes: [Transition: [[Transition]]]

    private init(_ layout: [String]) {
        let keys = layout.map(Array.init)
        let grid = GridGraph(width: keys[0].count, height: keys.count)
        let keypad = grid.filterVertices { keys[$0.y][$0.x] != " " }.snapshot()
        var routes: [Transition: [[Transition]]] = [:]
        for to in keypad.vertices() {
            let distances = keypad.unweightedDistances(from: to)
            let shortestMoves = shortestPathGraph(distancesToGoal: distances, neighbors: keypad.successors(of:))
            let nearestFirst = distances.sorted { $0.value < $1.value }.map(\.key)
            let commands = grid.vertexMap(repeating: [[Character]]()).tabulating(nearestFirst) { from, commandsFrom in
                if from == to { return [["A"]] }
                return shortestMoves.outgoingEdges(of: from).flatMap { move in
                    commandsFrom(move.destination).map { [Self.arrow(for: move)] + $0 }
                }
            }
            for from in keypad.vertices() {
                let transition = Transition(from: keys[from.y][from.x], to: keys[to.y][to.x])
                routes[transition] = commands[from].map(Transition.typing)
            }
        }
        self.routes = routes
    }

    func pressCosts(controlledBy controller: [Transition: Int]?) -> [Transition: Int] {
        routes.mapValues { alternatives in
            guard let controller else { return alternatives[0].count }
            return alternatives.minValue { commands in
                commands.sum { controller[$0]! }
            }!
        }
    }

    private static func arrow(for edge: SimpleEdge<GridGraph.Vertex>) -> Character {
        switch (edge.destination.x - edge.source.x, edge.destination.y - edge.source.y) {
            case (1, 0): ">"
            case (-1, 0): "<"
            case (0, 1): "v"
            case (0, -1): "^"
            default: preconditionFailure("Keypad moves connect adjacent keys")
        }
    }
}
