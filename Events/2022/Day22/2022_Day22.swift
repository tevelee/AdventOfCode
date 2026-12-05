import Utils
import Algorithms

public final class AoC_2022_Day22 {
    private let map: Map
    private let instructions: [Instruction]

    public init(_ input: Input) throws {
        let paragraphs = try input.wholeInput.paragraphs
        guard let mapInput = paragraphs.first, let instructionsInput = paragraphs.last?.first else {
            throw ParseError("Missing map or movement instructions")
        }
        map = try .init(from: mapInput)
        instructions = try .init(from: instructionsInput)
    }

    private lazy var initialState = State(tile: map.startingTile, facing: .right)

    public func solvePart1() -> Int {
        solve(with: WrapAround(on: map))
    }

    public func solvePart2() -> Int {
        solve(with: Cube(from: map))
    }

    private func solve(with strategy: MovingStrategy) -> Int {
        map.perform(instructions, initialState: initialState, movingStrategy: strategy).score
    }
}

private struct Position: Hashable, CustomStringConvertible {
    var row, column: Int

    func neighborPosition(in direction: Direction, distance: Int = 1) -> Position {
        switch direction {
        case .left:
            return Position(row: row, column: column - distance)
        case .right:
            return Position(row: row, column: column + distance)
        case .up:
            return Position(row: row - distance, column: column)
        case .down:
            return Position(row: row + distance, column: column)
        }
    }

    var description: String { "(\(row),\(column))" }
}

private struct Tile: Hashable {
    let position: Position
    let isWall: Bool

    var score: Int {
        1000 * (position.row + 1) + 4 * (position.column + 1)
    }
}

private struct State: Hashable {
    var tile: Tile
    var facing: Direction

    var score: Int {
        tile.score + facing.rawValue
    }

    func applying(block: (inout State) -> Void) -> State {
        var copy = self
        block(&copy)
        return copy
    }
}

private protocol MovingStrategy {
    func moveForward(from state: State) -> State
}

private struct WrapAround: MovingStrategy {
    private let map: Map

    init(on map: Map) {
        self.map = map
    }

    func moveForward(from state: State) -> State {
        let tile = moveForward(from: state.tile, in: state.facing)
        return state.applying { $0.tile = tile }
    }

    private func moveForward(from tile: Tile, in direction: Direction) -> Tile {
        let newPosition = tile.position.neighborPosition(in: direction)
        if let tile = map.tile(at: newPosition) {
            return tile
        } else {
            var tile = tile
            while true {
                let nextPosition = tile.position.neighborPosition(in: direction.opposite)
                if let nextTile = map.tile(at: nextPosition) {
                    tile = nextTile
                } else {
                    return tile
                }
            }
        }
    }
}

private struct Cube: MovingStrategy {
    private let map: Map
    private let edgeCrossings: [State: State]

    init(from map: Map) {
        self.map = map
        let size = Int(sqrt(Double(map.numberOfTiles) / 6))
        let faces = Self.foldNet(on: map, faceSize: size)
        var crossings: [State: State] = [:]
        for face in faces.values {
            for exit in Direction.allCases {
                let neighbor = faces[face.orientation.folded(toward: exit).face]!
                let entry = neighbor.orientation.edge(toward: face.orientation.face)
                let reversesOffset = face.orientation.edgeAxis(exit) != neighbor.orientation.edgeAxis(entry)

                for offset in 0..<size {
                    let departure = face.position(on: exit, offset: offset, size: size)
                    let arrivalOffset = reversesOffset ? size - 1 - offset : offset
                    let arrival = neighbor.position(on: entry, offset: arrivalOffset, size: size)
                    let leaving = State(tile: map.tile(at: departure)!, facing: exit)
                    crossings[leaving] = State(tile: map.tile(at: arrival)!, facing: entry.opposite)
                }
            }
        }
        edgeCrossings = crossings
    }

    private static func foldNet(on map: Map, faceSize: Int) -> [Face: PlacedFace] {
        let first = PlacedFace(origin: map.firstTilePosition, orientation: .init(face: .front, right: .right, down: .bottom))
        var faces = [first.orientation.face: first]
        var pending = [first]
        while let current = pending.popLast() {
            for direction in Direction.allCases {
                let origin = current.origin.neighborPosition(in: direction, distance: faceSize)
                guard map.tile(at: origin) != nil else { continue }
                let orientation = current.orientation.folded(toward: direction)
                guard faces[orientation.face] == nil else { continue }
                let neighbor = PlacedFace(origin: origin, orientation: orientation)
                faces[orientation.face] = neighbor
                pending.append(neighbor)
            }
        }
        precondition(faces.count == 6, "A cube net must fold into six faces")
        return faces
    }

    func moveForward(from state: State) -> State {
        let next: State
        if let crossing = edgeCrossings[state] {
            next = crossing
        } else {
            let neighbor = state.tile.position.neighborPosition(in: state.facing)
            next = State(tile: map.tile(at: neighbor)!, facing: state.facing)
        }
        withPuzzleTrace { print("From \(state.tile.position) facing \(state.facing) to \(next.tile.position) facing \(next.facing)") }
        return next
    }

    private enum Face {
        case front, back, left, right, top, bottom

        var opposite: Face {
            switch self {
            case .front: .back
            case .back: .front
            case .left: .right
            case .right: .left
            case .top: .bottom
            case .bottom: .top
            }
        }
    }

    // Which cube faces point outward, to the right, and down on the flat map.
    private struct Orientation {
        let face, right, down: Face

        func folded(toward edge: Direction) -> Self {
            switch edge {
            case .right: Self(face: right, right: face.opposite, down: down)
            case .left: Self(face: right.opposite, right: face, down: down)
            case .down: Self(face: down, right: right, down: face.opposite)
            case .up: Self(face: down.opposite, right: right, down: face)
            }
        }

        func edge(toward neighbor: Face) -> Direction {
            Direction.allCases.first { folded(toward: $0).face == neighbor }!
        }

        // Offsets increase left to right on a horizontal edge and top to bottom on a vertical one.
        func edgeAxis(_ edge: Direction) -> Face {
            switch edge {
            case .up, .down: right
            case .left, .right: down
            }
        }
    }

    private struct PlacedFace {
        let origin: Position
        let orientation: Orientation

        func position(on edge: Direction, offset: Int, size: Int) -> Position {
            switch edge {
            case .up: Position(row: origin.row, column: origin.column + offset)
            case .down: Position(row: origin.row + size - 1, column: origin.column + offset)
            case .left: Position(row: origin.row + offset, column: origin.column)
            case .right: Position(row: origin.row + offset, column: origin.column + size - 1)
            }
        }
    }
}

private struct Map {
    private let tiles: [Position: Tile]
    let startingTile: Tile
    let firstTilePosition: Position

    var numberOfTiles: Int { tiles.count }

    init(from lines: [String]) throws {
        var tiles: [Position: Tile] = [:]
        var startingTile: Tile?
        var firstTilePosition: Position?
        for (row, line) in lines.enumerated() {
            for (column, character) in line.enumerated() where !character.isWhitespace {
                let position = Position(row: row, column: column)
                if firstTilePosition == nil { firstTilePosition = position }
                if character == "." {
                    let tile = Tile(position: position, isWall: false)
                    tiles[position] = tile
                    if startingTile == nil {
                        startingTile = tile
                    }
                } else if character == "#" {
                    let tile = Tile(position: position, isWall: true)
                    tiles[position] = tile
                } else {
                    throw ParseError("Unknown map tile: \(character)")
                }
            }
        }
        self.tiles = tiles
        guard let startingTile, let firstTilePosition else {
            throw ParseError("Missing open starting tile")
        }
        self.startingTile = startingTile
        self.firstTilePosition = firstTilePosition
    }

    func tile(at position: Position) -> Tile? {
        tiles[position]
    }

    func perform(_ instructions: [Instruction], initialState: State, movingStrategy: MovingStrategy) -> State {
        var state = initialState
        for instruction in instructions {
            switch instruction {
            case let .turn(rotation):
                state.facing.apply(rotation: rotation)
            case let .moveForward(amount):
                for _ in 1...amount {
                    let newState = movingStrategy.moveForward(from: state)
                    if newState.tile.isWall {
                        break
                    } else {
                        state = newState
                    }
                }
            }
        }
        return state
    }
}

private extension Array where Element == Instruction {
    init(from input: String) throws {
        self = try input.chunked(on: \.isWholeNumber).map { isNumeric, value in
            if isNumeric, let value = Int(value) {
                return .moveForward(amount: value)
            } else if let rotation = value.first.flatMap(Rotation.init) {
                return .turn(rotation: rotation)
            } else {
                throw ParseError("Invalid map instruction: \(value)")
            }
        }
    }
}

private enum Instruction {
    case moveForward(amount: Int)
    case turn(rotation: Rotation)
}

private enum Rotation: Character {
    case clockwise = "R"
    case counterClockwise = "L"
}

private enum Direction: Int, CaseIterable {
    case right = 0
    case down = 1
    case left = 2
    case up = 3

    mutating func apply(rotation: Rotation) {
        var rawValue = self.rawValue
        switch rotation {
        case .clockwise: rawValue += 1
        case .counterClockwise: rawValue -= 1
        }
        self = Direction(rawValue: rawValue)
    }

    init(rawValue value: Int) {
        let cases = Self.allCases
        let rawValue = nonNegativeModulo(of: value, by: cases.count)
        self = cases.first { $0.rawValue == rawValue }!
    }

    var opposite: Direction {
        switch self {
        case .right: return .left
        case .left: return .right
        case .up: return .down
        case .down: return .up
        }
    }
}
