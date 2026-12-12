import Utils

public final class AoC_2021_Day2: Puzzle {
    private let lines: Lines

    public init(_ input: Input) {
        lines = input.lines
    }

    public convenience init(_ inputFileURL: URL) {
        self.init(.contentsOfFile(inputFileURL))
    }

    public convenience init(_ input: String) {
        self.init(.text(input))
    }

    public func solvePart1() async throws -> Int {
        try await followCourse { position, command, distance in
            switch command {
                case .up: position.depth -= distance
                case .down: position.depth += distance
                case .forward: position.horizontal += distance
            }
        }
    }

    public func solvePart2() async throws -> Int {
        var aim = 0
        return try await followCourse { position, command, distance in
            switch command {
                case .up: aim -= distance
                case .down: aim += distance
                case .forward:
                    position.horizontal += distance
                    position.depth += aim * distance
            }
        }
    }

    private func followCourse(_ move: (inout Position, Command, Int) -> Void) async throws -> Int {
        var position = Position()
        for try await line in lines {
            let words = line.split(separator: " ")
            let command = Command(rawValue: String(words[0]))!
            let distance = Int(words[1])!
            move(&position, command, distance)
        }
        return position.horizontal * position.depth
    }

    private struct Position {
        var horizontal: Int = 0
        var depth: Int = 0
    }

    private enum Command: String {
        case up, down, forward
    }
}
