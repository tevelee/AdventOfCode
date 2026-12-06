import Utils

public final class AoC_2026_Day2: Puzzle {
    private let program: [Color]

    public init(_ input: Input) throws {
        program = try input.wholeInput.compactMap(Color.init)
    }

    public func solvePart1() -> Int {
        var waypoint = Color.red
        var distance = 0
        for next in program {
            distance += waypoint.steps(to: next)
            waypoint = next
        }
        return distance
    }

    public func solvePart2() -> Int {
        var remaining = program.frequencies()
        var waypoint = Color.red
        var distance = 0

        while let next = remaining.keys.max(by: waypoint.steps(to:)) {
            let count = remaining.removeValue(forKey: next)!
            // Once at this color, another waypoint of the same color is a full cycle away.
            distance += waypoint.steps(to: next) + (count - 1) * Color.cycleLength
            waypoint = next
        }
        return distance
    }
}

private enum Color: Int, CaseIterable {
    case red, orange, yellow, green, blue, violet

    static let cycleLength = allCases.count

    init?(_ symbol: Character) {
        switch symbol {
        case "r": self = .red
        case "o": self = .orange
        case "y": self = .yellow
        case "g": self = .green
        case "b": self = .blue
        case "v": self = .violet
        default: return nil
        }
    }

    func steps(to next: Self) -> Int {
        let offset = next.rawValue - rawValue
        return offset > 0 ? offset : offset + Self.cycleLength
    }
}
