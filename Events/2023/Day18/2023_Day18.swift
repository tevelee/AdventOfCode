private import Algorithms
import Utils

public final class AoC_2023_Day18: Puzzle {
    private let entries: [Entry]

    public init(_ input: Input) throws {
        let instruction = /(?<direction>\w) (?<length>\d+) \(\#(?<color>.*?)\)/
        entries = try input.wholeInput.lines.compactMap { line in
            guard let output = line.firstMatch(of: instruction)?.output,
                  let direction = output.direction.first.flatMap(Direction.init),
                  let length = Int(output.length) else {
                return nil
            }
            return Entry(move: Move(direction: direction, length: length), color: String(output.color))
        }
    }

    public func solvePart1() -> Int {
        lagoonCapacity(for: entries.map(\.move))
    }

    public func solvePart2() -> Int {
        lagoonCapacity(for: entries.map { Move(hex: $0.color) })
    }

    private func lagoonCapacity(for moves: [Move]) -> Int {
        let polygon = path(moves: moves).map { ($0.x, $0.y) }
        return numberOfPoints(inside: polygon) + circumference(of: polygon)
    }

    private func path(
        from startingPosition: Position = Position(x: 0, y: 0),
        moves: [Move]
    ) -> [Position] {
        var current = startingPosition
        var positions: [Position] = [startingPosition]
        for move in moves {
            current.perform(move)
            positions.append(current)
        }
        return positions
    }
}

private struct Move {
    let direction: Direction
    let length: Int
}

extension Move {
    init(hex: String) {
        var characters = hex
        let direction = Direction.from(hexDigit: characters.removeLast())
        let length = Int(digits: characters.lazy.compactMap(\.hexDigitValue), radix: 16)
        self.init(direction: direction, length: length)
    }
}

private struct Entry {
    let move: Move
    let color: String
}

private enum Direction: Character {
    case up = "U"
    case left = "L"
    case down = "D"
    case right = "R"

    static func from(hexDigit: Character) -> Direction {
        switch hexDigit {
            case "0": .right
            case "1": .down
            case "2": .left
            case "3": .up
            default: fatalError("Invalid direction digit: \(hexDigit)")
        }
    }
}

private struct Position: Hashable {
    var x, y: Int

    mutating func perform(_ move: Move) {
        let length = move.length
        switch move.direction {
            case .up: y += length
            case .left: x -= length
            case .down: y -= length
            case .right: x += length
        }
    }
}
