import Graphs
import Utils

public final class AoC_2016_Day2 {
    private let input: Input
    public init(_ input: Input) { self.input = input }

    private func code(on rows: [String]) async throws -> String {
        var keys: [GridGraph.Vertex: Character] = [:]
        for (y, row) in rows.enumerated() {
            for (x, key) in row.enumerated() where key != " " { keys[.init(x: x, y: y)] = key }
        }
        let directions: [Character: GridDirection] = ["U": .up, "D": .down, "L": .left, "R": .right]
        var position = keys.first { $0.value == "5" }!.key
        var code = ""
        for try await line in input.lines {
            for instruction in line {
                guard let direction = directions[instruction] else { throw ParseError(line) }
                let next = position.moved(direction)
                if keys[next] != nil { position = next }
            }
            code.append(keys[position]!)
        }
        return code
    }

    public func solvePart1() async throws -> String { try await code(on: ["123", "456", "789"]) }
    public func solvePart2() async throws -> String { try await code(on: ["  1", " 234", "56789", " ABC", "  D"]) }
}
