import RegexBuilder
import Utils

public final class AoC_2022_Day15: Puzzle {
    private let sensors: [Sensor]

    public init(_ input: Input) throws {
        let coordinate = integerCapture(matching: /-?\d+/)
        let report = Regex {
            "Sensor at x="
            coordinate
            ", y="
            coordinate
            ": closest beacon is at x="
            coordinate
            ", y="
            coordinate
        }
        sensors = try input.wholeInput.lines.map { line in
            let (_, x, y, beaconX, beaconY) = try report.parse(line, as: "sensor report")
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
                if let beacon = uncoveredPosition(on: side, within: range) {
                    return beacon.tuningFrequency
                }
            }
        }
        return 0
    }

    private func uncoveredPosition(on side: PerimeterSide, within range: ClosedRange<Int>) -> Position? {
        guard range.overlaps(side.xRange), range.overlaps(side.yRange) else { return nil }

        // A sensor covering both ends of a straight segment covers everything between them.
        if sensors.contains(where: { $0.covers(side.start) && $0.covers(side.end) }) { return nil }
        guard let (first, second) = side.halves else { return side.start }
        return uncoveredPosition(on: first, within: range) ?? uncoveredPosition(on: second, within: range)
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

    var justOutsideCoverage: [PerimeterSide] {
        let distance = radius + 1
        let north = Position(x: position.x, y: position.y - distance)
        let east = Position(x: position.x + distance, y: position.y)
        let south = Position(x: position.x, y: position.y + distance)
        let west = Position(x: position.x - distance, y: position.y)
        return [.init(start: north, end: east), .init(start: east, end: south),
                .init(start: south, end: west), .init(start: west, end: north)]
    }
}

private struct PerimeterSide {
    let start, end: Position

    var xRange: ClosedRange<Int> { min(start.x, end.x)...max(start.x, end.x) }
    var yRange: ClosedRange<Int> { min(start.y, end.y)...max(start.y, end.y) }

    var halves: (Self, Self)? {
        guard start != end else { return nil }
        let dx = (end.x - start.x).signum()
        let dy = (end.y - start.y).signum()
        let half = abs(end.x - start.x) / 2
        let middle = Position(x: start.x + dx * half, y: start.y + dy * half)
        let next = Position(x: middle.x + dx, y: middle.y + dy)
        return (Self(start: start, end: middle), Self(start: next, end: end))
    }
}

private struct Position: Hashable {
    let x, y: Int

    func distance(to other: Position) -> Int {
        abs(other.x - x) + abs(other.y - y)
    }

    var tuningFrequency: Int { x * 4_000_000 + y }
}
