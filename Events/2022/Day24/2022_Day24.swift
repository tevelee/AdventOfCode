import Graphs
import Utils

public final class AoC_2022_Day24: Puzzle {
    private let entrance, exit: Int
    private let moves: [[Int]]
    private let horizontalWinds, verticalWinds: [[Bool]]
    private let period: Int

    public init(_ input: Input) throws {
        let map: [[Character]] = try input.wholeInput.lines.map(Array.init)
        guard map.count >= 3, let first = map.first, first.count >= 3,
              map.allSatisfy({ $0.count == first.count }),
              let start = first.firstIndex(of: "."), let finish = map.last?.firstIndex(of: ".") else {
            throw ParseError()
        }

        let stride = first.count
        let cells = map.count * stride
        entrance = start
        exit = (map.count - 1) * stride + finish
        let grid = GridGraph(width: stride, height: map.count).filterVertices { map[$0.y][$0.x] != "#" }
        var moves = Array(repeating: [Int](), count: cells)
        for position in grid.vertices() {
            let square = position.y * stride + position.x
            moves[square] = [square] // Waiting in place is also a move.
            for edge in grid.outgoingEdges(of: position) {
                moves[square].append(edge.destination.y * stride + edge.destination.x)
            }
        }
        self.moves = moves

        (horizontalWinds, verticalWinds) = Self.forecastBlizzards(in: map, rowLength: stride)
        period = lowestCommonMultiple(horizontalWinds.count, verticalWinds.count)
    }

    private static func forecastBlizzards(in map: [[Character]], rowLength: Int) -> (horizontal: [[Bool]], vertical: [[Bool]]) {
        let width = rowLength - 2, height = map.count - 2
        let cells = map.count * rowLength
        // Horizontal winds repeat after one valley width, vertical winds after one height.
        var horizontal = Array(repeating: Array(repeating: false, count: cells), count: width)
        var vertical = Array(repeating: Array(repeating: false, count: cells), count: height)
        for y in 1...height {
            for x in 1...width {
                switch map[y][x] {
                    case "<", ">":
                        let direction = map[y][x] == ">" ? 1 : -1
                        for time in 0..<width {
                            let column = 1 + nonNegativeModulo(of: x - 1 + direction * time, by: width)
                            horizontal[time][y * rowLength + column] = true
                        }
                    case "^", "v":
                        let direction = map[y][x] == "v" ? 1 : -1
                        for time in 0..<height {
                            let row = 1 + nonNegativeModulo(of: y - 1 + direction * time, by: height)
                            vertical[time][row * rowLength + x] = true
                        }
                    default: break
                }
            }
        }
        return (horizontal, vertical)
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

    private func arrivalTime(from source: Int, to destination: Int, departingAt departure: Int) -> Int? {
        var visited = Array(repeating: Array(repeating: false, count: moves.count), count: period)
        visited[departure % period][source] = true
        var frontier = [source]
        var minute = departure
        while !frontier.isEmpty {
            minute += 1
            let phase = minute % period
            let horizontal = horizontalWinds[minute % horizontalWinds.count]
            let vertical = verticalWinds[minute % verticalWinds.count]
            var next: [Int] = []
            for square in frontier {
                for move in moves[square] where !horizontal[move] && !vertical[move] && !visited[phase][move] {
                    if move == destination { return minute }
                    visited[phase][move] = true
                    next.append(move)
                }
            }
            frontier = next
        }
        return nil
    }
}
