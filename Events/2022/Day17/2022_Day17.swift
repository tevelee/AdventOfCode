import Utils

public final class AoC_2022_Day17: Puzzle {
    private let jets: [Int]

    public init(_ input: Input) throws {
        jets = try input.wholeInput.filter { !$0.isWhitespace }.map { character in
            switch character {
                case "<": -1
                case ">": 1
                default: throw ParseError()
            }
        }
        guard !jets.isEmpty else { throw ParseError() }
    }

    public func solvePart1() -> Int {
        height(after: 2022)
    }

    public func solvePart2() -> Int {
        height(after: 1_000_000_000_000)
    }

    private func height(after numberOfRocks: Int) -> Int {
        var chamber = Chamber(jets: jets)
        var heights = [0]
        var lowestRowsTouched: [Int] = []
        var depth = 1
        var seen: [Surface: Int] = [:]

        for count in 0..<numberOfRocks {
            var surface = chamber.surface(depth: depth)
            if let previous = seen[surface] {
                let lowest = lowestRowsTouched[previous..<count].min()!
                let requiredDepth = heights[previous] - lowest
                if requiredDepth <= depth {
                    // Every collision in this period consulted matching rows, so it will repeat after translation.
                    let period = count - previous
                    let (cycles, remainder) = (numberOfRocks - previous).quotientAndRemainder(dividingBy: period)
                    let gain = chamber.height - heights[previous]
                    return heights[previous + remainder] + cycles * gain
                }
                depth = requiredDepth
                surface = chamber.surface(depth: depth)
                seen.removeAll(keepingCapacity: true)
            }
            seen[surface] = count
            lowestRowsTouched.append(chamber.dropRock())
            heights.append(chamber.height)
        }
        return chamber.height
    }
}

private struct Surface: Hashable {
    let nextShape: Int
    let nextJet: Int
    let rows: [ChamberRow]
}

private struct ChamberRow: Hashable {
    static let columns = 0..<7
    private var occupiedColumns: UInt8 = 0

    func isOccupied(at column: Int) -> Bool {
        occupiedColumns & (1 << column) != 0
    }

    mutating func occupy(_ column: Int) {
        occupiedColumns |= 1 << column
    }
}

private struct Chamber: ~Copyable {
    private let jets: [Int]
    private var nextJet = 0
    private var nextShape = 0
    private var rows: [ChamberRow] = []

    init(jets: [Int]) {
        self.jets = jets
    }

    var height: Int { rows.count }

    func surface(depth: Int) -> Surface {
        Surface(nextShape: nextShape, nextJet: nextJet, rows: Array(rows.suffix(depth)))
    }

    mutating func dropRock() -> Int {
        let shape = Self.shapes[nextShape]
        var column = 2
        var row = height + 3
        while true {
            let pushedColumn = column + jets[nextJet]
            nextJet = (nextJet + 1) % jets.count
            if fits(shape, atColumn: pushedColumn, row: row) { column = pushedColumn }
            if fits(shape, atColumn: column, row: row - 1) {
                row -= 1
            } else {
                for cell in shape {
                    let y = row + cell.y
                    while y >= rows.count { rows.append(ChamberRow()) }
                    rows[y].occupy(column + cell.x)
                }
                nextShape = (nextShape + 1) % Self.shapes.count
                return row - 1 // The final downward move probes the lowest row of this drop.
            }
        }
    }

    private func fits(_ shape: [Cell], atColumn column: Int, row: Int) -> Bool {
        guard row >= 0 else { return false }
        for cell in shape {
            let x = column + cell.x
            let y = row + cell.y
            if !ChamberRow.columns.contains(x) { return false }
            if y < rows.count, rows[y].isOccupied(at: x) { return false }
        }
        return true
    }

    private typealias Cell = (x: Int, y: Int)

    private static let shapes: [[Cell]] = [
        [(0, 0), (1, 0), (2, 0), (3, 0)],
        [(1, 0), (0, 1), (1, 1), (2, 1), (1, 2)],
        [(0, 0), (1, 0), (2, 0), (2, 1), (2, 2)],
        [(0, 0), (0, 1), (0, 2), (0, 3)],
        [(0, 0), (1, 0), (0, 1), (1, 1)],
    ]
}
