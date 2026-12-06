public final class AoC_2021_Day25: Puzzle {
    private let eastbound: Herd
    private let southbound: Herd
    private let occupied: [Bool]

    public convenience init(_ input: Input) throws {
        self.init(try input.wholeInput)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ input: String) {
        let rows = Array(input.lines)
        let width = rows.first?.count ?? 0
        let cells = Array(rows.joined())
        occupied = cells.map { $0 != "." }
        eastbound = Herd(
            positions: cells.indices.filter { cells[$0] == ">" },
            destinations: cells.indices.map { position in
                let nextColumn = (position % width + 1) % width
                return position / width * width + nextColumn
            }
        )
        southbound = Herd(
            positions: cells.indices.filter { cells[$0] == "v" },
            destinations: cells.indices.map { ($0 + width) % cells.count }
        )
    }

    public func solvePart1() -> Int {
        var occupied = occupied
        var eastbound = eastbound
        var southbound = southbound
        var step = 0
        var moved: Bool
        repeat {
            step += 1
            let movedEast = eastbound.advance(on: &occupied)
            let movedSouth = southbound.advance(on: &occupied)
            moved = movedEast || movedSouth
        } while moved
        return step
    }

    private struct Herd {
        var positions: [Int]
        let destinations: [Int]

        mutating func advance(on occupied: inout [Bool]) -> Bool {
            let before = occupied
            var moved = false
            for index in positions.indices {
                let position = positions[index]
                let destination = destinations[position]
                if before[destination] { continue }
                occupied[position] = false
                occupied[destination] = true
                positions[index] = destination
                moved = true
            }
            return moved
        }
    }
}
