import Utils

public final class AoC_2022_Day15: Puzzle {
    private let sensors: [Sensor]

    public init(_ input: Input) throws {
        let pattern = /Sensor at x=(-?\d+), y=(-?\d+): closest beacon is at x=(-?\d+), y=(-?\d+)/
        sensors = try input.wholeInput.lines.map { line in
            guard let match = line.wholeMatch(of: pattern),
                  let x = Int(match.1), let y = Int(match.2),
                  let beaconX = Int(match.3), let beaconY = Int(match.4) else {
                throw ParseError("Invalid sensor report: \(line)")
            }
            return Sensor(position: Position(x: x, y: y), closestBeacon: Position(x: beaconX, y: beaconY))
        }
    }

    public func solvePart1(y: Int) -> Int {
        let coverage = RangeSet(sensors.compactMap { $0.coverage(onRow: y) })
        let beacons = Set(sensors.map(\.closestBeacon).filter { $0.y == y })
        return coverage.ranges.sum(of: \.count) - beacons.count
    }

    public func solvePart2(range: ClosedRange<Int>) -> Int {
        let corner = Position(x: range.lowerBound, y: range.lowerBound)
        if sensors.allSatisfy({ !$0.covers(corner) }) { return corner.tuningFrequency }

        // The only missing beacon borders a covered tile. It lies one step
        // beyond the reach of at least one sensor.
        for sensor in sensors {
            for side in sensor.justOutsideCoverage {
                if let beacon = uncoveredPosition(from: side.start, to: side.end, within: range) {
                    return beacon.tuningFrequency
                }
            }
        }
        return 0
    }

    private func uncoveredPosition(from start: Position, to end: Position, within range: ClosedRange<Int>) -> Position? {
        guard range.overlaps(min(start.x, end.x)...max(start.x, end.x)),
              range.overlaps(min(start.y, end.y)...max(start.y, end.y)) else { return nil }

        // A sensor covering both ends of a straight segment covers everything between them.
        if sensors.contains(where: { $0.covers(start) && $0.covers(end) }) { return nil }
        if start == end { return start }

        let dx = (end.x - start.x).signum()
        let dy = (end.y - start.y).signum()
        let half = abs(end.x - start.x) / 2
        let middle = Position(x: start.x + dx * half, y: start.y + dy * half)
        let next = Position(x: middle.x + dx, y: middle.y + dy)
        return uncoveredPosition(from: start, to: middle, within: range)
            ?? uncoveredPosition(from: next, to: end, within: range)
    }
}

private struct Sensor {
    let position, closestBeacon: Position
    let radius: Int

    init(position: Position, closestBeacon: Position) {
        self.position = position
        self.closestBeacon = closestBeacon
        radius = position.distance(to: closestBeacon)
    }

    func covers(_ point: Position) -> Bool {
        position.distance(to: point) <= radius
    }

    func coverage(onRow y: Int) -> Range<Int>? {
        let reach = radius - abs(position.y - y)
        guard reach >= 0 else { return nil }
        return (position.x - reach)..<(position.x + reach + 1)
    }

    var justOutsideCoverage: [(start: Position, end: Position)] {
        let distance = radius + 1
        let north = Position(x: position.x, y: position.y - distance)
        let east = Position(x: position.x + distance, y: position.y)
        let south = Position(x: position.x, y: position.y + distance)
        let west = Position(x: position.x - distance, y: position.y)
        return [(north, east), (east, south), (south, west), (west, north)]
    }
}

private struct Position: Hashable {
    let x, y: Int

    func distance(to other: Position) -> Int {
        abs(other.x - x) + abs(other.y - y)
    }

    var tuningFrequency: Int { x * 4_000_000 + y }
}
