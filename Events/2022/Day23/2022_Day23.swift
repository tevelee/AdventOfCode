import Utils

public final class AoC_2022_Day23: Puzzle {
    private let grove: Grove

    public init(_ input: Input) throws {
        let elves = try input.wholeInput.lines.enumerated().flatMap { row, line in
            line.enumerated().compactMap { column, tile in
                tile == "#" ? Position(row: row, column: column) : nil
            }
        }
        grove = Grove(elves: elves)
    }

    public func solvePart1() -> Int {
        var grove = grove
        for _ in 0..<10 {
            _ = grove.spreadOut()
        }
        return grove.emptyGround
    }

    public func solvePart2() -> Int {
        var grove = grove
        var round = 1
        while grove.spreadOut() { round += 1 }
        return round
    }
}

private struct Grove {
    var elves: [Position]
    private var priorities = Direction.allCases

    init(elves: [Position]) {
        self.elves = elves
    }

    var emptyGround: Int {
        guard let bounds = Bounds(enclosing: elves) else { return 0 }
        return bounds.rows.count * bounds.columns.count - elves.count
    }

    mutating func spreadOut() -> Bool {
        guard let bounds = Bounds(enclosing: elves) else { return false }
        let ground = Ground(elves: elves, bounds: bounds)
        var proposals: [(elf: Int, destination: Position)] = []
        var votes = Array(repeating: 0, count: ground.occupied.count)

        for (elf, position) in elves.enumerated() {
            if let direction = ground.proposedDirection(from: position, priorities: priorities) {
                let destination = position.moved(direction)
                votes[ground.index(of: destination)] += 1
                proposals.append((elf, destination))
            }
        }

        var moved = false
        for (elf, destination) in proposals where votes[ground.index(of: destination)] == 1 {
            elves[elf] = destination
            moved = true
        }
        let first = priorities.removeFirst()
        priorities.append(first)
        return moved
    }
}

private struct Position {
    let row, column: Int

    func moved(_ direction: Direction) -> Self {
        switch direction {
        case .north: Self(row: row - 1, column: column)
        case .south: Self(row: row + 1, column: column)
        case .west: Self(row: row, column: column - 1)
        case .east: Self(row: row, column: column + 1)
        }
    }
}

private enum Direction: CaseIterable {
    case north, south, west, east
}

private struct Bounds {
    let rows, columns: ClosedRange<Int>

    init?(enclosing elves: [Position]) {
        guard let rows = elves.minAndMaxValues(of: \.row),
              let columns = elves.minAndMaxValues(of: \.column) else { return nil }
        self.rows = rows.min...rows.max
        self.columns = columns.min...columns.max
    }
}

private struct Ground {
    private let bounds: Bounds
    private let width: Int
    private(set) var occupied: [Bool]

    init(elves: [Position], bounds: Bounds) {
        self.bounds = bounds
        // The extra border includes every square an elf could propose this round.
        width = bounds.columns.count + 2
        occupied = Array(repeating: false, count: width * (bounds.rows.count + 2))
        for elf in elves { occupied[index(of: elf)] = true }
    }

    func index(of position: Position) -> Int {
        (position.row - bounds.rows.lowerBound + 1) * width + position.column - bounds.columns.lowerBound + 1
    }

    func proposedDirection(from position: Position, priorities: [Direction]) -> Direction? {
        let center = index(of: position)
        let north = center - width
        let south = center + width
        let northClear = !occupied[north - 1] && !occupied[north] && !occupied[north + 1]
        let southClear = !occupied[south - 1] && !occupied[south] && !occupied[south + 1]
        let westClear = !occupied[north - 1] && !occupied[center - 1] && !occupied[south - 1]
        let eastClear = !occupied[north + 1] && !occupied[center + 1] && !occupied[south + 1]
        if northClear && southClear && westClear && eastClear { return nil }

        return priorities.first { direction in
            switch direction {
            case .north: northClear
            case .south: southClear
            case .west: westClear
            case .east: eastClear
            }
        }
    }
}
