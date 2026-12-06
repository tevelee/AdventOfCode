import RegexBuilder
import Utils

public final class AoC_2022_Day9: Puzzle {
    private let input: Input

    public init(_ input: Input) {
        self.input = input
    }

    public func solvePart1() async throws -> Int {
        try await tailPositionsVisited(knotCount: 2)
    }

    public func solvePart2() async throws -> Int {
        try await tailPositionsVisited(knotCount: 10)
    }

    private func tailPositionsVisited(knotCount: Int) async throws -> Int {
        var rope = Rope(knotCount: knotCount)
        var visited: Set<Position> = []
        for try await line in input.lines {
            let (direction, steps) = try parse(line: line)
            for _ in 1...steps {
                rope.drag(in: direction)
                visited.insert(rope.tail)
            }
        }
        return visited.count
    }
}

private struct Rope {
    private var knots: [Position]
    var tail: Position {
        knots.last!
    }

    init(knotCount: Int) {
        knots = Array(repeating: Position(x: 0, y: 0), count: knotCount)
    }

    mutating func drag(in direction: Direction) {
        knots[0].move(in: direction)
        for index in knots.indices.dropFirst() {
            knots[index].follow(knots[index - 1])
        }
    }
}

private enum Direction: Character {
    case up = "U"
    case down = "D"
    case left = "L"
    case right = "R"
}

private struct Position: Hashable {
    var x: Int
    var y: Int

    mutating func move(in direction: Direction) {
        switch direction {
        case .up:
            y += 1
        case .down:
            y -= 1
        case .left:
            x -= 1
        case .right:
            x += 1
        }
    }

    mutating func follow(_ preceding: Position) {
        let dx = preceding.x - x
        let dy = preceding.y - y
        let isTouching = abs(dx) <= 1 && abs(dy) <= 1
        guard !isTouching else { return }
        x += dx.signum()
        y += dy.signum()
    }
}

private func parse(line: String) throws -> (direction: Direction, steps: Int) {
    let regex = Regex {
        TryCapture {
            ChoiceOf {
                "U"
                "D"
                "L"
                "R"
            }
        } transform: {
            $0.first.flatMap(Direction.init)
        }
        " "
        Capture(.integer)
    }
    guard let output = line.wholeMatch(of: regex)?.output else {
        throw ParseError("Invalid rope motion: \(line)")
    }
    return (direction: output.1, steps: output.2)
}
