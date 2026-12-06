import Algorithms

public final class AoC_2022_Day14: Puzzle {
    private let rocks: Set<Point>
    private let deepestRock: Int
    private let source = Point(x: 500, y: 0)

    public init(_ input: Input) throws {
        var rocks: Set<Point> = []
        for line in try input.wholeInput.lines {
            let path = try line.split(separator: " -> ").map(Point.init)
            if let first = path.first { rocks.insert(first) }
            for (start, end) in path.adjacentPairs() {
                if start.x == end.x {
                    for y in min(start.y, end.y)...max(start.y, end.y) {
                        rocks.insert(Point(x: start.x, y: y))
                    }
                } else if start.y == end.y {
                    for x in min(start.x, end.x)...max(start.x, end.x) {
                        rocks.insert(Point(x: x, y: start.y))
                    }
                } else {
                    throw ParseError("Rock paths must be horizontal or vertical: \(line)")
                }
            }
        }
        self.rocks = rocks
        deepestRock = rocks.maxValue(of: \.y) ?? source.y
    }

    public func solvePart1() -> Int {
        settledSand(floor: nil)
    }

    public func solvePart2() -> Int {
        settledSand(floor: deepestRock + 2)
    }

    private func settledSand(floor: Int?) -> Int {
        guard !rocks.contains(source) else { return 0 }
        var occupied = rocks
        var descent = [source]
        var settled = 0
        while let grain = descent.last {
            let nextRow = grain.y + 1
            if floor == nil && nextRow > deepestRock { break }
            if nextRow != floor, let next = grain.fallOptions.first(where: { !occupied.contains($0) }) {
                descent.append(next)
            } else {
                occupied.insert(grain)
                settled += 1
                // The next grain follows the same path up to the last open position.
                descent.removeLast()
            }
        }
        return settled
    }

    private struct Point: Hashable {
        let x, y: Int

        var fallOptions: [Point] {
            [Point(x: x, y: y + 1), Point(x: x - 1, y: y + 1), Point(x: x + 1, y: y + 1)]
        }

        init(x: Int, y: Int) {
            self.x = x
            self.y = y
        }

        init(_ coordinates: Substring) throws {
            let (x, y) = try coordinates.split(separator: ",").elements()
            guard let x = Int(x), let y = Int(y) else { throw ParseError("Invalid rock coordinates: \(coordinates)") }
            self.init(x: x, y: y)
        }
    }
}
