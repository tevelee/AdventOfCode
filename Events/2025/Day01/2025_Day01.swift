import Utils

public final class AoC_2025_Day1: Puzzle {
    private let rotations: AnyAsyncSequence<Int>
    private let dialSize = 100

    public init(_ input: Input) {
        rotations = input.lines.map { line in
            guard let match = line.wholeMatch(of: /(?<direction>[LR])(?<clicks>\d+)/),
                  let clicks = Int(match.clicks) else { throw ParseError("invalid input line") }
            return match.direction == "L" ? -clicks : clicks
        }.eraseToAnyAsyncSequence()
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
        for try await rotation in rotations {
            total += visitsDuringRotation(position, rotation)
            position += rotation
        }
        return total
    }
}
