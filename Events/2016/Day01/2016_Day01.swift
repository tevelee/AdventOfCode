import Graphs
import Utils

public final class AoC_2016_Day1 {
    private let route: [(turnRight: Bool, blocks: Int)]

    public init(_ input: Input) throws {
        route = try input.wholeInput.split { $0 == "," || $0.isWhitespace }.map { instruction in
            guard let turn = instruction.first, "LR".contains(turn), let blocks = Int(instruction.dropFirst()), blocks >= 0 else {
                throw ParseError(String(instruction))
            }
            return (turn == "R", blocks)
        }
    }

    private func distance(stopAtRevisit: Bool) -> Int {
        var heading = GridDirection.up, position = GridGraph.Vertex(x: 0, y: 0)
        var visited: Set = [position]
        for (turnRight, blocks) in route {
            heading = turnRight ? heading.quarterTurns.right : heading.quarterTurns.left
            for _ in 0..<blocks {
                position = position.moved(heading)
                if stopAtRevisit, !visited.insert(position).inserted { return abs(position.x) + abs(position.y) }
            }
        }
        return stopAtRevisit ? 0 : abs(position.x) + abs(position.y)
    }

    public func solvePart1() -> Int { distance(stopAtRevisit: false) }
    public func solvePart2() -> Int { distance(stopAtRevisit: true) }
}
