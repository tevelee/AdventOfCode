import Graphs
import Utils

public final class AoC_2015_Day3 {
    private let input: Input

    public init(_ input: Input) { self.input = input }

    public func solvePart1() async throws -> Int { try await housesVisited(by: 1) }
    public func solvePart2() async throws -> Int { try await housesVisited(by: 2) }

    private func housesVisited(by couriers: Int) async throws -> Int {
        let origin = GridGraph.Vertex(x: 0, y: 0)
        var positions = Array(repeating: origin, count: couriers)
        var visited: Set = [origin]
        var courier = 0
        for try await instruction in input.characters {
            let direction: GridDirection
            switch instruction {
            case "^": direction = .up
            case ">": direction = .right
            case "v": direction = .down
            case "<": direction = .left
            default: continue
            }
            positions[courier] = positions[courier].moved(direction)
            visited.insert(positions[courier])
            courier = (courier + 1) % couriers
        }
        return visited.count
    }
}
