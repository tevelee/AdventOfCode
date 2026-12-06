import Graphs
import Utils

public final class AoC_2023_Day22: Puzzle {
    private let settled: [SettledBrick]

    public init(_ input: Input) throws {
        let bricks = try input.wholeInput.lines.map(Brick.init).sorted(by: \.bottom)
        var surface: [Column: (height: Int, brick: Int)] = [:]
        var settled: [SettledBrick] = []
        for (index, brick) in bricks.enumerated() {
            let footprint = brick.footprint
            let contacts = footprint.compactMap { surface[$0] }.maxima(by: \.height)
            let landingHeight = contacts.first?.height ?? 0
            let supporters = Set(contacts.map(\.brick))
            settled.append(SettledBrick(supportCount: supporters.count))
            for supporter in supporters { settled[supporter].bricksAbove.append(index) }
            for column in footprint {
                surface[column] = (landingHeight + brick.height, index)
            }
        }
        self.settled = settled
    }

    public func solvePart1() -> Int {
        settled.count { brick in
            brick.bricksAbove.allSatisfy { settled[$0].supportCount > 1 }
        }
    }

    public func solvePart2() -> Int {
        settled.indices.sum { numberThatFall(afterRemoving: $0) }
    }

    private func numberThatFall(afterRemoving brick: Int) -> Int {
        var lostSupports: [Int: Int] = [:]
        let fallen = reachableVertices(from: brick) { below, fall in
            for above in settled[below].bricksAbove {
                lostSupports[above, default: 0] += 1
                if lostSupports[above] == settled[above].supportCount {
                    fall(above)
                }
            }
        }
        return fallen.count - 1
    }
}

private struct SettledBrick {
    let supportCount: Int
    var bricksAbove: [Int] = []
}

private struct Column: Hashable {
    let x, y: Int
}

private struct Brick {
    let bottom, height: Int
    let footprint: [Column]

    init(_ line: String) throws {
        let (start, end) = try line.split("~").elements()
        let (x1, y1, z1) = try start.integers.elements()
        let (x2, y2, z2) = try end.integers.elements()
        bottom = min(z1, z2)
        height = abs(z1 - z2) + 1
        footprint = (min(x1, x2)...max(x1, x2)).flatMap { x in
            (min(y1, y2)...max(y1, y2)).map { Column(x: x, y: $0) }
        }
    }
}
