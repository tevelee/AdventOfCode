import Utils

public final class AoC_2020_Day12 {
    private struct Offset {
        var east: Int
        var north: Int

        mutating func move(_ offset: Self, by distance: Int) {
            east += offset.east * distance
            north += offset.north * distance
        }

        mutating func turnRight(degrees: Int) {
            for _ in 0..<nonNegativeModulo(of: degrees / 90, by: 4) {
                self = Self(east: north, north: -east)
            }
        }
    }

    private let input: Input

    public init(_ input: Input) { self.input = input }

    private func navigate(usingWaypoint: Bool) async throws -> Int {
        var ship = Offset(east: 0, north: 0)
        var bearing = usingWaypoint ? Offset(east: 10, north: 1) : Offset(east: 1, north: 0)
        for try await line in input.lines {
            guard let action = line.first, let value = Int(line.dropFirst()) else { throw ParseError(line) }
            switch action {
            case "F": ship.move(bearing, by: value)
            case "L", "R":
                guard value.isMultiple(of: 90) else { throw ParseError(line) }
                bearing.turnRight(degrees: action == "R" ? value : -value)
            default:
                let direction: Offset
                switch action {
                case "N": direction = Offset(east: 0, north: 1)
                case "S": direction = Offset(east: 0, north: -1)
                case "E": direction = Offset(east: 1, north: 0)
                case "W": direction = Offset(east: -1, north: 0)
                default: throw ParseError(line)
                }
                if usingWaypoint { bearing.move(direction, by: value) }
                else { ship.move(direction, by: value) }
            }
        }
        return abs(ship.east) + abs(ship.north)
    }

    public func solvePart1() async throws -> Int { try await navigate(usingWaypoint: false) }
    public func solvePart2() async throws -> Int { try await navigate(usingWaypoint: true) }
}
