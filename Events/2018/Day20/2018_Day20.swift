import Graphs
import Utils

public final class AoC_2018_Day20 {
    private typealias Room = SIMD2<Int>
    private let distances: [Room: Int]

    public init(_ input: Input) throws {
        var doors: [Room: Set<Room>] = [:], rooms: Set<Room> = [.zero]
        var branches: [(start: Set<Room>, ends: Set<Room>)] = []
        let steps: [Character: Room] = ["N": [0,-1], "S": [0,1], "E": [1,0], "W": [-1,0]]
        for symbol in try input.wholeInput {
            if let step = steps[symbol] {
                rooms = Set(rooms.map { from in
                    let to = from &+ step
                    doors[from, default: []].insert(to)
                    doors[to, default: []].insert(from)
                    return to
                })
            } else {
                switch symbol {
                case "(": branches.append((rooms, []))
                case "|":
                    guard var branch = branches.popLast() else { throw ParseError() }
                    branch.ends.formUnion(rooms)
                    rooms = branch.start
                    branches.append(branch)
                case ")":
                    guard let branch = branches.popLast() else { throw ParseError() }
                    rooms.formUnion(branch.ends)
                default: break
                }
            }
        }
        let maze = LazyIncidenceGraph { [doors] (room: Room) in doors[room, default: []] }
        distances = maze.unweightedDistances(from: .zero)
    }

    public func solvePart1() -> Int { distances.values.max() ?? 0 }
    public func solvePart2(minimumDoors: Int) -> Int { distances.values.count { $0 >= minimumDoors } }
}
