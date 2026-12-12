import Graphs
import Utils

private typealias Position = GridGraph.Vertex

public final class AoC_2024_Day15: Puzzle {
    private let warehouse: Warehouse
    private let instructions: [GridDirection]

    public init(_ input: Input) throws {
        let (map, moves) = try input.wholeInput.paragraphs.elements()
        var walls: Set<Position> = []
        var boxes: Set<Position> = []
        var robot: Position?
        for (y, row) in map.enumerated() {
            for (x, tile) in row.enumerated() {
                let position = Position(x: x, y: y)
                switch tile {
                    case "#": walls.insert(position)
                    case "O": boxes.insert(position)
                    case "@": robot = position
                    default: break
                }
            }
        }
        guard let robot else { throw ParseError("Missing warehouse robot") }
        warehouse = Warehouse(walls: walls, boxes: boxes, robot: robot, boxWidth: .single)
        instructions = moves.flatMap { $0.compactMap(GridDirection.init(instruction:)) }
    }

    public func solvePart1() -> Int {
        sumOfGPSCoordinates(afterMovingIn: warehouse)
    }

    public func solvePart2() -> Int {
        sumOfGPSCoordinates(afterMovingIn: warehouse.widened)
    }

    private func sumOfGPSCoordinates(afterMovingIn warehouse: Warehouse) -> Int {
        var warehouse = warehouse
        for direction in instructions {
            warehouse.moveRobot(direction)
        }
        return warehouse.boxes.sum { 100 * $0.y + $0.x }
    }
}

private struct Warehouse {
    let walls: Set<Position>
    // A box is identified by its leftmost cell, which also gives its GPS coordinate.
    var boxes: Set<Position>
    var robot: Position
    let boxWidth: BoxWidth

    var widened: Self {
        Self(
            walls: Set(walls.flatMap { wall in
                let left = wall.doubledX
                return [left, left.moved(.right)]
            }),
            boxes: Set(boxes.map(\.doubledX)),
            robot: robot.doubledX,
            boxWidth: .wide
        )
    }

    private func box(occupying cell: Position) -> Position? {
        if boxes.contains(cell) { return cell }
        let left = cell.moved(.left)
        return boxWidth == .wide && boxes.contains(left) ? left : nil
    }

    mutating func moveRobot(_ direction: GridDirection) {
        let destination = robot.moved(direction)
        var cellsToCheck = [destination]
        var pushedBoxes: Set<Position> = []
        while let cell = cellsToCheck.popLast() {
            if walls.contains(cell) { return }
            if let box = box(occupying: cell), pushedBoxes.insert(box).inserted {
                cellsToCheck.append(contentsOf: boxWidth.cells(startingAt: box.moved(direction)))
            }
        }

        // Every box can move. Vacate all their old cells before placing any of them.
        boxes.subtract(pushedBoxes)
        boxes.formUnion(pushedBoxes.map { $0.moved(direction) })
        robot = destination
    }
}

private enum BoxWidth {
    case single, wide

    func cells(startingAt left: Position) -> [Position] {
        switch self {
            case .single: [left]
            case .wide: [left, left.moved(.right)]
        }
    }
}

private extension GridDirection {
    init?(instruction: Character) {
        switch instruction {
            case "^": self = .up
            case "<": self = .left
            case "v": self = .down
            case ">": self = .right
            default: return nil
        }
    }
}

private extension Position {
    var doubledX: Position { Position(x: 2 * x, y: y) }
}
