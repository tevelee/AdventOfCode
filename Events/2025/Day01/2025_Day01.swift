import RegexBuilder
import Utils

public final class AoC_2025_Day1: Puzzle {
    private let lines: Lines
    private let dialSize = 100

    public init(_ input: Input) {
        lines = input.lines
    }

    public func solvePart1() async throws -> Int {
        try await countZeroVisits { position, rotation in
            (position + rotation).isMultiple(of: dialSize) ? 1 : 0
        }
    }

    public func solvePart2() async throws -> Int {
        try await countZeroVisits { position, rotation in
            // Orient the dial in the direction of travel so each completed turn passes zero.
            let direction = rotation.signum()
            let start = position * direction
            let end = (position + rotation) * direction
            return floorDiv(end, dialSize) - floorDiv(start, dialSize)
        }
    }

    private func countZeroVisits(_ visitsDuringRotation: (_ position: Int, _ rotation: Int) -> Int) async throws -> Int {
        var position = 50
        var total = 0
        let instruction = Regex {
            /([LR])/
            integerCapture()
        }
        for try await line in lines {
            let (_, direction, clicks) = try instruction.parse(line, as: "dial rotation")
            let rotation = direction == "L" ? -clicks : clicks
            total += visitsDuringRotation(position, rotation)
            position += rotation
        }
        return total
    }
}
