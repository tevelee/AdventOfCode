import Utils

public final class AoC_2026_Day3 {
    private let positionsInOrder: [Position]
    private let positions: Set<Position>
    private let minX = 0
    private lazy var maxX = positions.maxValue(of: \.x)!
    private lazy var maxY = positions.maxValue(of: \.y)!

    public init(_ input: Input) throws {
        positionsInOrder = try input.wholeInput.lines.enumerated().flatMap { y, line in
            line.enumerated().compactMap { x, character in
                if character == "#" {
                    Position(x: x, y: y)
                } else {
                    nil
                }
            }
        }
        positions = Set(positionsInOrder)
    }

    public func solvePart1() -> Int {
        (1 ... max(maxX, maxY)).sum { size in
            positions.count { topLeft in
                let topRight = Position(x: topLeft.x, y: topLeft.y + size)
                let bottomLeft = Position(x: topLeft.x + size, y: topLeft.y)
                let bottomRight = Position(x: topLeft.x + size, y: topLeft.y + size)
                return positions.contains(topRight) && positions.contains(bottomLeft) && positions.contains(bottomRight)
            }
        }
    }

    public func solvePart2() -> Int {
        positionsInOrder.allPairs().count { p, q in
            let pToQ = Vector(x: q.x - p.x, y: q.y - p.y)
            let pointsDownOrDownRight = pToQ.y > 0 && pToQ.x >= 0
            guard pointsDownOrDownRight else { return false }

            let perpendicular = pToQ.rotatedBy90
            let oppositeP = p + perpendicular
            let oppositeQ = q + perpendicular
            let oppositeSideFits = oppositeP.y >= 0 && oppositeQ.x <= maxX
            guard oppositeSideFits else { return false }

            return positions.contains(oppositeP) && positions.contains(oppositeQ)
        }
    }
}

private struct Position: Hashable, CustomStringConvertible {
    let x, y: Int
    
    var description: String {
        "(\(x),\(y))"
    }
}

private struct Vector: Hashable {
    let x, y: Int
    
    var rotatedBy90: Vector {
        Vector(x: y, y: -x)
    }
}

private func + (_ lhs: Position, _ rhs: Vector) -> Position {
    Position(x: lhs.x + rhs.x, y: lhs.y + rhs.y)
}
