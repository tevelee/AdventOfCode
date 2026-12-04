import Graphs
import Utils

public final class AoC_2022_Day24 {
    private let entrance: Position
    private let exit: Position
    private let valley: [[Character]]
    private let width, height, period: Int

    public init(_ input: Input) throws {
        let rows: [[Character]] = try input.wholeInput.lines.map(Array.init)
        guard rows.count >= 3, let first = rows.first, first.count >= 3,
              rows.allSatisfy({ $0.count == first.count }),
              let entranceColumn = first.firstIndex(of: "."),
              let exitColumn = rows.last?.firstIndex(of: ".") else { throw ParseError() }
        width = first.count - 2
        height = rows.count - 2
        period = lowestCommonMultiple(width, height)
        entrance = Position(row: -1, column: entranceColumn - 1)
        exit = Position(row: height, column: exitColumn - 1)
        valley = rows.dropFirst().dropLast().map { Array($0.dropFirst().dropLast()) }
    }

    private lazy var firstArrival = arrivalTime(from: entrance, to: exit, departingAt: 0)

    public func solvePart1() -> Int {
        firstArrival ?? 0
    }

    public func solvePart2() -> Int {
        guard let firstArrival,
              let returnArrival = arrivalTime(from: exit, to: entrance, departingAt: firstArrival) else { return 0 }
        return arrivalTime(from: entrance, to: exit, departingAt: returnArrival) ?? 0
    }

    private func arrivalTime(from source: Position, to destination: Position, departingAt minute: Int) -> Int? {
        let graph = LazyIncidenceGraph { (state: Expedition) in
            let phase = (state.phase + 1) % self.period
            return state.position.possibleMoves.compactMap { position in
                self.isOpen(position, at: phase) ? Expedition(position: position, phase: phase) : nil
            }
        }
        let route = graph.shortestPath(
            from: Expedition(position: source, phase: minute % period),
            until: { $0.position == destination },
            using: .aStar(weight: .uniform(1), heuristic: .init { state, _ in state.position.distance(to: destination) })
        )
        return route.map { minute + $0.edges.count }
    }

    private func isOpen(_ position: Position, at minute: Int) -> Bool {
        if position == entrance || position == exit { return true }
        let (row, column) = (position.row, position.column)
        guard (0..<height).contains(row), (0..<width).contains(column) else { return false }

        // Rewind each wind direction to see which blizzard could occupy this square.
        return valley[row][nonNegativeModulo(of: column - minute, by: width)] != ">"
            && valley[row][(column + minute) % width] != "<"
            && valley[nonNegativeModulo(of: row - minute, by: height)][column] != "v"
            && valley[(row + minute) % height][column] != "^"
    }
}

private struct Expedition: Hashable {
    let position: Position
    let phase: Int
}

private struct Position: Hashable {
    let row, column: Int

    var possibleMoves: [Position] {
        [self, Position(row: row + 1, column: column), Position(row: row - 1, column: column),
         Position(row: row, column: column + 1), Position(row: row, column: column - 1)]
    }

    func distance(to other: Position) -> Int {
        abs(row - other.row) + abs(column - other.column)
    }
}

private struct ParseError: Error {}
