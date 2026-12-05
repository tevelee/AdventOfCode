import Utils

public final class AoC_2024_Day6 {
    private let obstacles: Set<Position>
    private let start: Position
    private let width, height: Int

    public init(_ input: Input) throws {
        let lines = try input.wholeInput.lines
        var obstacles: Set<Position> = []
        var start: Position?
        for (row, line) in lines.enumerated() {
            for (column, tile) in line.enumerated() {
                let position = Position(x: column, y: row)
                switch tile {
                case "#": obstacles.insert(position)
                case "^": start = position
                default: break
                }
            }
        }
        guard let start else { throw ParseError() }
        self.start = start
        self.obstacles = obstacles
        width = lines.first?.count ?? 0
        height = lines.count
    }

    // The guard follows the original patrol until the first approach to a new obstruction.
    private lazy var firstApproaches: [Position: Guard]? = {
        var guardOnPatrol = Guard(position: start, heading: .up)
        var approaches: [Position: Guard] = [:]
        var visited: Set<Guard> = []
        while contains(guardOnPatrol.position) {
            guard visited.insert(guardOnPatrol).inserted else { return nil }
            let ahead = guardOnPatrol.position.moved(guardOnPatrol.heading)
            if obstacles.contains(ahead) {
                guardOnPatrol.heading = guardOnPatrol.heading.turnedRight
            } else {
                if ahead != start, contains(ahead), approaches[ahead] == nil {
                    approaches[ahead] = guardOnPatrol
                }
                guardOnPatrol.position = ahead
            }
        }
        return approaches
    }()

    public func solvePart1() -> Int {
        firstApproaches.map { $0.count + 1 } ?? 0
    }

    public func solvePart2() -> Int {
        guard let firstApproaches else { return 0 }
        var straightRuns: [Guard: Int] = [:]
        return firstApproaches.count { obstruction, approach in
            var patrol = Guard(position: approach.position, heading: approach.heading.turnedRight)
            var turns: Set<Guard> = []
            while turns.insert(patrol).inserted {
                let distance: Int
                if let cached = straightRuns[patrol] {
                    distance = cached
                } else {
                    distance = stepsUntilTurnOrExit(from: patrol)
                    straightRuns[patrol] = distance
                }
                if let ahead = patrol.distanceAhead(to: obstruction), ahead <= distance {
                    patrol.position = patrol.position.moved(patrol.heading, by: ahead - 1)
                } else {
                    patrol.position = patrol.position.moved(patrol.heading, by: distance)
                    if !contains(patrol.position) { return false }
                }
                patrol.heading = patrol.heading.turnedRight
            }
            return true
        }
    }

    private func stepsUntilTurnOrExit(from patrol: Guard) -> Int {
        var position = patrol.position
        var steps = 0
        while contains(position) {
            let ahead = position.moved(patrol.heading)
            if obstacles.contains(ahead) { break }
            position = ahead
            steps += 1
        }
        return steps
    }

    private func contains(_ position: Position) -> Bool {
        (0..<width).contains(position.x) && (0..<height).contains(position.y)
    }
}

private struct Guard: Hashable {
    var position: Position
    var heading: Direction

    func distanceAhead(to obstruction: Position) -> Int? {
        let distance: Int
        switch heading {
        case .up where position.x == obstruction.x: distance = position.y - obstruction.y
        case .down where position.x == obstruction.x: distance = obstruction.y - position.y
        case .left where position.y == obstruction.y: distance = position.x - obstruction.x
        case .right where position.y == obstruction.y: distance = obstruction.x - position.x
        default: return nil
        }
        return distance > 0 ? distance : nil
    }
}

private struct Position: Hashable {
    let x, y: Int

    func moved(_ direction: Direction, by steps: Int = 1) -> Position {
        switch direction {
        case .up: Position(x: x, y: y - steps)
        case .down: Position(x: x, y: y + steps)
        case .left: Position(x: x - steps, y: y)
        case .right: Position(x: x + steps, y: y)
        }
    }
}

private enum Direction: Int {
    case up, right, down, left

    var turnedRight: Self { Self(rawValue: rawValue + 1) ?? .up }
}
