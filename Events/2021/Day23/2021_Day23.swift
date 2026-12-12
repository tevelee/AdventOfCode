import Graphs

public final class AoC_2021_Day23: Puzzle {
    private let diagram: [String]

    public convenience init(_ input: Input) throws {
        try self.init(input.wholeInput)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ input: String) {
        diagram = Array(input.lines)
    }

    public func solvePart1() -> Int {
        leastEnergy(in: diagram)
    }

    public func solvePart2() -> Int {
        var unfolded = diagram
        unfolded.insert(contentsOf: ["  #D#C#B#A#", "  #D#B#A#C#"], at: 3)
        return leastEnergy(in: unfolded)
    }

    private func leastEnergy(in diagram: [String]) -> Int {
        let roomRows = diagram.dropFirst(2).dropLast().map(Array.init)
        let depth = roomRows.count
        let rooms = Amphipod.allCases.map { home in
            roomRows.reversed().compactMap { Amphipod($0[home.doorway + 1]) }
        }
        let hallway = diagram[1].dropFirst().dropLast().map(Amphipod.init)
        let initial = Burrow(rooms: rooms, hallway: hallway)
        let graph = LazyIncidenceGraph(edges: { (burrow: Burrow) in burrow.moves(depth: depth) })
        let path = graph.shortestPath(from: initial, until: \.isOrganized, using: .aStar(
            weight: .init { move, _ in move.energy },
            heuristic: .init { burrow, _ in burrow.minimumRemainingEnergy(depth: depth) }
        ))
        return path?.edges.sum(of: \.energy) ?? 0
    }

    private enum Amphipod: Int, CaseIterable {
        case amber, bronze, copper, desert

        init?(_ symbol: Character) {
            switch symbol {
                case "A": self = .amber
                case "B": self = .bronze
                case "C": self = .copper
                case "D": self = .desert
                default: return nil
            }
        }

        var doorway: Int { 2 + rawValue * 2 }

        var energyPerStep: Int {
            switch self {
                case .amber: 1
                case .bronze: 10
                case .copper: 100
                case .desert: 1_000
            }
        }
    }

    private struct Move: EdgeProtocol {
        let source: Burrow
        let destination: Burrow
        let energy: Int
    }

    private struct Burrow: Hashable {
        private static let hallwayStops = [0, 1, 3, 5, 7, 9, 10]

        // Each room is ordered from the back wall toward its doorway.
        var rooms: [[Amphipod]]
        var hallway: [Amphipod?]

        var isOrganized: Bool {
            hallway.allSatisfy { $0 == nil } && Amphipod.allCases.allSatisfy(roomIsReady)
        }

        func roomIsReady(for home: Amphipod) -> Bool {
            rooms[home.rawValue].allSatisfy { $0 == home }
        }

        func hallwayIsClear(from source: Int, to destination: Int) -> Bool {
            let path = source < destination ? (source + 1)..<(destination + 1) : destination..<source
            return hallway[path].allSatisfy { $0 == nil }
        }

        func moves(depth: Int) -> [Move] {
            // Moving straight home frees the hallway. It can always be done before other moves.
            for (position, occupant) in hallway.enumerated() {
                guard let pod = occupant, roomIsReady(for: pod),
                      hallwayIsClear(from: position, to: pod.doorway) else { continue }
                var next = self
                next.hallway[position] = nil
                next.rooms[pod.rawValue].append(pod)
                let steps = abs(position - pod.doorway) + depth - rooms[pod.rawValue].count
                return [Move(source: self, destination: next, energy: steps * pod.energyPerStep)]
            }

            var moves: [Move] = []
            for home in Amphipod.allCases where !roomIsReady(for: home) {
                let room = rooms[home.rawValue]
                let pod = room.last!
                let stepsToHall = depth - room.count + 1
                var outside = self
                outside.rooms[home.rawValue].removeLast()

                if home != pod, roomIsReady(for: pod), hallwayIsClear(from: home.doorway, to: pod.doorway) {
                    var next = outside
                    next.rooms[pod.rawValue].append(pod)
                    let steps = stepsToHall + abs(home.doorway - pod.doorway) + depth - rooms[pod.rawValue].count
                    return [Move(source: self, destination: next, energy: steps * pod.energyPerStep)]
                }

                for stop in Self.hallwayStops where hallwayIsClear(from: home.doorway, to: stop) {
                    var next = outside
                    next.hallway[stop] = pod
                    let steps = stepsToHall + abs(home.doorway - stop)
                    moves.append(Move(source: self, destination: next, energy: steps * pod.energyPerStep))
                }
            }
            return moves
        }

        func minimumRemainingEnergy(depth: Int) -> Int {
            // Ignore blockers. Every unsettled pod must reach its doorway, then enter an open slot.
            var energy = 0
            for (position, occupant) in hallway.enumerated() {
                guard let pod = occupant else { continue }
                energy += abs(position - pod.doorway) * pod.energyPerStep
            }
            for home in Amphipod.allCases {
                let room = rooms[home.rawValue]
                let settled = room.prefix { $0 == home }.count
                let openSlots = depth - settled
                energy += openSlots * (openSlots + 1) / 2 * home.energyPerStep
                for index in settled..<room.count {
                    let pod = room[index]
                    let steps = depth - index + abs(home.doorway - pod.doorway)
                    energy += steps * pod.energyPerStep
                }
            }
            return energy
        }
    }
}
