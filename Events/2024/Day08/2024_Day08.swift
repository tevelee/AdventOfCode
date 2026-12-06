import Graphs
import Utils

private typealias Position = GridGraph.Vertex

public final class AoC_2024_Day8: Puzzle {
    private let roof: GridGraph
    private let pairs: [(Position, Position)]

    public init(_ input: Input) throws {
        let lines = try input.wholeInput.lines
        roof = GridGraph(width: lines.first?.count ?? 0, height: lines.count)

        var antennas: [Character: [Position]] = [:]
        for (row, line) in lines.enumerated() {
            for (column, frequency) in line.enumerated() where frequency != "." && frequency != "#" {
                antennas[frequency, default: []].append(Position(x: column, y: row))
            }
        }
        pairs = antennas.values.flatMap { $0.allPairs() }
    }

    public func solvePart1() -> Int {
        var antinodes: Set<Position> = []
        for (first, second) in pairs {
            let reflections = [first.reflected(across: second), second.reflected(across: first)]
            antinodes.formUnion(reflections.filter(roof.contains))
        }
        return antinodes.count
    }

    public func solvePart2() -> Int {
        var antinodes: Set<Position> = []
        for (first, second) in pairs {
            let step = first.smallestStep(toward: second)
            antinodes.formUnion(roof.ray(from: first, by: step))
            antinodes.formUnion(roof.ray(from: first, by: (-step.dx, -step.dy)))
        }
        return antinodes.count
    }
}

private extension Position {
    func reflected(across center: Self) -> Self {
        Self(x: center.x + (center.x - x), y: center.y + (center.y - y))
    }

    func smallestStep(toward other: Self) -> (dx: Int, dy: Int) {
        let dx = other.x - x, dy = other.y - y
        let divisor = greatestCommonDivisor(dx, dy)
        return (dx / divisor, dy / divisor)
    }
}
