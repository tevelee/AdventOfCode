import Graphs
import Utils

public final class AoC_2019_Day17 {
    private let program: [Int]
    public convenience init(_ input: Input) throws { try self.init(program: input.wholeInput.integers) }
    package init(program: [Int]) { self.program = program }

    private typealias Tile = GridGraph.Vertex
    private struct Camera {
        var scaffold: Set<Tile> = []
        var robot: Tile?
        var heading = GridDirection.up

        init(_ output: [Int]) {
            let headings: [Character: GridDirection] = ["^": .up, ">": .right, "v": .down, "<": .left]
            let image = String(decoding: output.compactMap(UInt8.init(exactly:)), as: UTF8.self)
            for (y, row) in image.lines.enumerated() {
                for (x, pixel) in row.enumerated() {
                    let tile = Tile(x: x, y: y)
                    if let direction = headings[pixel] { robot = tile; heading = direction }
                    if pixel == "#" || headings[pixel] != nil { scaffold.insert(tile) }
                }
            }
        }

        func route() -> [String]? {
            guard var tile = robot else { return nil }
            var remaining = scaffold.subtracting([tile])
            var departures: [GridDirection: Set<Tile>] = [:]
            var facing = heading, instructions: [String] = []
            while !remaining.isEmpty {
                guard departures[facing, default: []].insert(tile).inserted else { return nil }
                var steps = 0
                while !remaining.isEmpty && scaffold.contains(tile.moved(facing)) {
                    tile = tile.moved(facing)
                    remaining.remove(tile)
                    steps += 1
                }
                if steps > 0 { instructions.append(String(steps)) }
                if remaining.isEmpty { break }
                let (left, right) = facing.quarterTurns
                if scaffold.contains(tile.moved(left)) {
                    instructions.append("L")
                    facing = left
                } else if scaffold.contains(tile.moved(right)) {
                    instructions.append("R")
                    facing = right
                } else { return nil }
            }
            return instructions
        }

        func coversScaffold(_ moves: [String]) -> Bool {
            guard var tile = robot else { return false }
            var visited: Set<Tile> = [tile], facing = heading
            for move in moves {
                switch move {
                case "L": facing = facing.quarterTurns.left
                case "R": facing = facing.quarterTurns.right
                default:
                    guard let steps = Int(move), steps > 0 else { return false }
                    for _ in 0..<steps {
                        tile = tile.moved(facing)
                        guard scaffold.contains(tile) else { return false }
                        visited.insert(tile)
                    }
                }
            }
            return visited == scaffold
        }
    }

    private lazy var camera: Camera = {
        var computer = IntcodeComputer(program)
        return Camera(computer.run())
    }()

    public func solvePart1() -> Int {
        let grid = camera.scaffold
        let directions: [GridDirection] = [.up, .right, .down, .left]
        return grid.filter { tile in directions.allSatisfy { grid.contains(tile.moved($0)) } }.sum { $0.x * $0.y }
    }

    package func coversScaffold(main: String, a: String, b: String, c: String) -> Bool {
        let functions = ["A": a, "B": b, "C": c]
        let calls = main.components(separatedBy: ",")
        guard calls.allSatisfy({ functions[$0] != nil }) else { return false }
        return camera.coversScaffold(calls.flatMap { functions[$0]!.components(separatedBy: ",") })
    }

    package func movementInput(main: String, a: String, b: String, c: String, video: Bool) -> [UInt8] {
        Array(([main, a, b, c, video ? "y" : "n"].joined(separator: "\n") + "\n").utf8)
    }

    private func compress(_ route: ArraySlice<String>, routines: [[String]] = [], calls: [String] = []) -> [String]? {
        let names = ["A", "B", "C"]
        if route.isEmpty, let first = routines.first {
            let definitions = routines + Array(repeating: first, count: 3 - routines.count)
            return [calls.joined(separator: ",")] + definitions.map { $0.joined(separator: ",") }
        }
        guard calls.count < 10 else { return nil }
        for (i, routine) in routines.enumerated() where route.starts(with: routine) {
            if let result = compress(route.dropFirst(routine.count), routines: routines, calls: calls + [names[i]]) {
                return result
            }
        }
        guard routines.count < 3 else { return nil }
        for end in route.indices where Int(route[end]) != nil {
            let routine = Array(route[...end])
            guard routine.joined(separator: ",").count <= 20 else { break }
            if let result = compress(route.dropFirst(routine.count), routines: routines + [routine], calls: calls + [names[routines.count]]) {
                return result
            }
        }
        return nil
    }

    public func solvePart2() -> Int {
        guard let route = camera.route(), let functions = compress(route[...]) else { return 0 }
        var vacuum = IntcodeComputer(program)
        vacuum[0] = 2
        let bytes = movementInput(main: functions[0], a: functions[1], b: functions[2], c: functions[3], video: false)
        vacuum.input.append(contentsOf: bytes.map(Int.init))
        return vacuum.run().last ?? 0
    }
}
