import Collections
import Graphs
import Utils

public final class AoC_2016_Day22 {
    private typealias Position = GridGraph.Vertex
    private struct Node { let position: Position, capacity, used: Int }
    private let nodes: [Node], neighbors: [[Int]], origin: Int, goal: Int

    public init(_ input: Input) throws {
        let nodes: [Node] = try input.wholeInput.lines.filter { $0.hasPrefix("/dev/") }.map { line in
            let values = line.split(whereSeparator: \.isWhitespace)
            guard values.count >= 3, let capacity = Int(values[1].dropLast()), let used = Int(values[2].dropLast()) else { throw ParseError(line) }
            let coordinates = values[0].split(separator: "-").suffix(2)
            let (x, y) = try coordinates.compactMap { Int($0.dropFirst()) }.elements()
            return Node(position: Position(x: x, y: y), capacity: capacity, used: used)
        }
        let indices = Dictionary(uniqueKeysWithValues: nodes.enumerated().map { ($0.element.position, $0.offset) })
        guard let origin = indices[Position(x: 0, y: 0)], let goal = nodes.indices.filter({ nodes[$0].position.y == 0 }).max(by: { nodes[$0].position.x < nodes[$1].position.x }) else { throw ParseError() }
        self.nodes = nodes
        self.origin = origin
        self.goal = goal
        neighbors = nodes.map { node in [GridDirection.up, .right, .down, .left].compactMap { indices[node.position.moved($0)] } }
    }

    public func solvePart1() -> Int {
        nodes.indices.sum { a in
            nodes.indices.count { b in a != b && nodes[a].used > 0 && nodes[a].used <= nodes[b].capacity - nodes[b].used }
        }
    }

    private struct Slide: Hashable { let empty, goal: Int }
    private struct Storage: Hashable { let used: [Int], goal: Int }

    public func solvePart2() -> Int {
        let empties = nodes.indices.filter { nodes[$0].used == 0 }
        if empties.count == 1, let open = slidingRegion(around: empties[0]) {
            return shortest(from: Slide(empty: empties[0], goal: goal), finished: { $0.goal == origin }) { state in
                neighbors[state.empty].filter(open.contains).map { source in
                    Slide(empty: source, goal: source == state.goal ? state.empty : state.goal)
                }
            }
        }
        return shortest(from: Storage(used: nodes.map(\.used), goal: goal), finished: { $0.goal == origin }) { state in
            var moves: [Storage] = []
            for source in nodes.indices where state.used[source] > 0 {
                for destination in neighbors[source] where state.used[source] <= nodes[destination].capacity - state.used[destination] {
                    var used = state.used
                    used[destination] += used[source]
                    used[source] = 0
                    moves.append(Storage(used: used, goal: source == state.goal ? destination : state.goal))
                }
            }
            return moves
        }
    }

    // Collapse storage amounts only when every movable payload fits every empty
    // node, no two payloads fit together, and no transfer can change a wall.
    private func slidingRegion(around empty: Int) -> Set<Int>? {
        let open = Set(nodes.indices.filter { nodes[$0].used <= nodes[empty].capacity })
        let payloads = open.map { nodes[$0].used }.filter { $0 > 0 }.sorted()
        guard let smallest = payloads.first, let largest = payloads.last,
              open.allSatisfy({ nodes[$0].capacity >= largest }),
              payloads.count < 2 || open.allSatisfy({ nodes[$0].capacity < smallest + payloads[1] }) else { return nil }
        for wall in nodes.indices where !open.contains(wall) {
            for next in neighbors[wall] {
                if open.contains(next) {
                    if nodes[wall].used <= nodes[next].capacity || smallest <= nodes[wall].capacity - nodes[wall].used { return nil }
                } else if nodes[wall].used <= nodes[next].capacity - nodes[next].used { return nil }
            }
        }
        return open
    }

    private func shortest<State: Hashable>(from start: State, finished: (State) -> Bool, neighbors: (State) -> [State]) -> Int {
        var queue: Deque = [(start, 0)], seen: Set = [start]
        while let (state, distance) = queue.popFirst() {
            if finished(state) { return distance }
            for next in neighbors(state) where seen.insert(next).inserted { queue.append((next, distance + 1)) }
        }
        return 0
    }
}
