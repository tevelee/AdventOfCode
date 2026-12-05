import Utils

public final class AoC_2024_Day8 {
    private let width, height: Int
    private let pairs: [(Position, Position)]

    public init(_ input: Input) throws {
        let lines = try input.wholeInput.lines
        width = lines.first?.count ?? 0
        height = lines.count

        var antennas: [Character: [Position]] = [:]
        for (row, line) in lines.enumerated() {
            for (column, frequency) in line.enumerated() where frequency != "." && frequency != "#" {
                antennas[frequency, default: []].append(Position(x: column, y: row))
            }
        }
        pairs = antennas.values.flatMap { positions in
            positions.combinations(ofCount: 2).map { ($0[0], $0[1]) }
        }
    }

    public func solvePart1() -> Int {
        var antinodes: Set<Position> = []
        for (first, second) in pairs {
            let separation = second - first
            for point in [first - separation, second + separation] where contains(point) {
                antinodes.insert(point)
            }
        }
        return antinodes.count
    }

    public func solvePart2() -> Int {
        var antinodes: Set<Position> = []
        for (first, second) in pairs {
            let step = (second - first).smallestStep
            var point = first
            while contains(point) {
                antinodes.insert(point)
                point = point + step
            }
            point = first - step
            while contains(point) {
                antinodes.insert(point)
                point = point - step
            }
        }
        return antinodes.count
    }

    private func contains(_ position: Position) -> Bool {
        (0..<width).contains(position.x) && (0..<height).contains(position.y)
    }
}

private struct Position: Hashable {
    let x, y: Int

    var smallestStep: Self {
        let divisor = greatestCommonDivisor(abs(x), abs(y))
        return Self(x: x / divisor, y: y / divisor)
    }

    static func + (lhs: Self, rhs: Self) -> Self {
        Self(x: lhs.x + rhs.x, y: lhs.y + rhs.y)
    }

    static func - (lhs: Self, rhs: Self) -> Self {
        Self(x: lhs.x - rhs.x, y: lhs.y - rhs.y)
    }
}
