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
        let keypad = grid.filterVertices { keys[$0.y][$0.x] != " " }.memoized()
        var routes: [Transition: [[Transition]]] = [:]
        for to in keypad.vertices() {
            let shortestMoves = shortestPathGraph(
                distancesToGoal: keypad.unweightedDistances(from: to),
                neighbors: keypad.successors(of:)
            ).memoized()
            for from in keypad.vertices() {
                let transition = Transition(from: keys[from.y][from.x], to: keys[to.y][to.x])
                if from == to {
                    routes[transition] = [Transition.typing("A")]
                } else {
                    routes[transition] = shortestMoves.allPaths(from: from, to: to).map { route in
                        Transition.typing(route.edges.map(Self.arrow) + ["A"])
                    }
                }
            }
        }
        self.routes = routes
    }

    func pressCosts(controlledBy controller: [Transition: Int]?) -> [Transition: Int] {
        routes.mapValues { alternatives in
            guard let controller else { return alternatives[0].count }
            return alternatives.map { commands in
                commands.sum { controller[$0]! }
            }.min()!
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
