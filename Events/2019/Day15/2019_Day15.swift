import Collections
import Graphs
import Utils

public final class AoC_2019_Day15 {
    private let program: [Int]
    public init(_ input: Input) throws { program = try input.wholeInput.integers }

    private typealias Room = GridGraph.Vertex
    private static let moves: [(command: Int, heading: GridDirection)] = [(1, .up), (2, .down), (3, .left), (4, .right)]

    private lazy var map: (open: Set<Room>, oxygen: Room?) = {
        let start = Room(x: 0, y: 0)
        var open: Set<Room> = [start], explored: Set<Room> = [start]
        var frontier: Deque = [(start, IntcodeComputer(program))]
        var oxygen: Room?
        while let (room, computer) = frontier.popFirst() {
            for move in Self.moves {
                let next = room.moved(move.heading)
                guard explored.insert(next).inserted else { continue }
                var droid = computer
                droid.input.append(move.command)
                guard case .output(let status) = droid.nextEvent(), status != 0 else { continue }
                open.insert(next)
                if status == 2 { oxygen = next }
                frontier.append((next, droid))
            }
        }
        return (open, oxygen)
    }()

    private lazy var minutesFromOxygen: [Room: Int] = {
        guard let oxygen = map.oxygen else { return [:] }
        let passages = LazyIncidenceGraph { [open = map.open] (room: Room) in
            Self.moves.map { room.moved($0.heading) }.filter(open.contains)
        }
        return passages.unweightedDistances(from: oxygen)
    }()

    public func solvePart1() -> Int { minutesFromOxygen[Room(x: 0, y: 0)] ?? 0 }
    public func solvePart2() -> Int { minutesFromOxygen.values.max() ?? 0 }
}
