import Graphs
import Utils

public final class AoC_2020_Day11 {
    private typealias Seat = GridGraph.Vertex
    private let seats: [Seat]
    private let seatIndices: [Seat: Int]
    private let layout: [[Character]]
    private let initiallyOccupied: [Bool]

    public init(_ input: Input) throws {
        let layout: [[Character]] = try input.wholeInput.lines.map(Array.init)
        self.layout = layout
        seats = layout.enumerated().flatMap { y, row in
            row.indices.compactMap { x in row[x] == "." ? nil : Seat(x: x, y: y) }
        }
        seatIndices = Dictionary(uniqueKeysWithValues: seats.enumerated().map { ($1, $0) })
        initiallyOccupied = seats.map { layout[$0.y][$0.x] == "#" }
    }

    private func neighbors(of seat: Seat, lookingPastFloor: Bool) -> [Int] {
        GridDirection.allCases.compactMap { direction in
            var point = seat.moved(direction)
            while layout.indices.contains(point.y), layout[point.y].indices.contains(point.x) {
                if let neighbor = seatIndices[point] { return neighbor }
                if !lookingPastFloor { break }
                point = point.moved(direction)
            }
            return nil
        }
    }

    package func occupiedSeatsVisible(x: Int, y: Int) -> Int {
        neighbors(of: Seat(x: x, y: y), lookingPastFloor: true).count { initiallyOccupied[$0] }
    }

    private func settledOccupancy(lookingPastFloor: Bool, tolerance: Int) -> Int {
        let neighbors = seats.map { self.neighbors(of: $0, lookingPastFloor: lookingPastFloor) }
        var occupied = initiallyOccupied
        while true {
            let next = occupied.indices.map { seat in
                let count = neighbors[seat].count { occupied[$0] }
                return occupied[seat] ? count < tolerance : count == 0
            }
            if next == occupied { return next.count { $0 } }
            occupied = next
        }
    }

    public func solvePart1() -> Int { settledOccupancy(lookingPastFloor: false, tolerance: 4) }
    public func solvePart2() -> Int { settledOccupancy(lookingPastFloor: true, tolerance: 5) }
}
