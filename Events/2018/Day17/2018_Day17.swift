import Utils

public final class AoC_2018_Day17 {
    private typealias Point = SIMD2<Int>
    private let clay: Set<Point>
    private let depths: ClosedRange<Int>

    public init(_ input: Input) throws {
        var clay: Set<Point> = []
        for line in try input.wholeInput.lines {
            let (fixed, start, end) = try line.integers.elements()
            for value in start...end {
                clay.insert(line.hasPrefix("x=") ? Point(fixed, value) : Point(value, fixed))
            }
        }
        guard let range = clay.minAndMaxValues(of: \.y) else { throw ParseError() }
        self.clay = clay
        depths = range.min...range.max
    }

    private lazy var water: (reached: Int, retained: Int) = {
        var reservoir = Reservoir(clay: clay, bottom: depths.upperBound)
        reservoir.fill(from: Point(500, 0))
        return (reservoir.reached.count { depths.contains($0.y) }, reservoir.settled.count { depths.contains($0.y) })
    }()

    public func solvePart1() -> Int { water.reached }
    public func solvePart2() -> Int { water.retained }
}

private struct Reservoir {
    typealias Point = SIMD2<Int>
    let clay: Set<Point>
    let bottom: Int
    var reached: Set<Point> = []
    var settled: Set<Point> = []

    mutating func fill(from spring: Point) {
        var streams = [spring]
        while let source = streams.popLast() {
            guard !isSolid(source), let shelf = fall(from: source) else { continue }
            let left = bank(from: shelf, direction: -1), right = bank(from: shelf, direction: 1)
            for x in left.x...right.x {
                let point = Point(x, shelf.y)
                reached.insert(point)
                if left.closed && right.closed && settled.insert(point).inserted {
                    // Settling here may support an earlier spill from the row above.
                    let above = Point(x, shelf.y - 1)
                    if reached.contains(above) { streams.append(above) }
                }
            }
            for bank in [left, right] where !bank.closed {
                let spill = Point(bank.x, shelf.y + 1)
                if !reached.contains(spill) { streams.append(spill) }
            }
        }
    }

    private mutating func fall(from source: Point) -> Point? {
        var point = source
        while point.y <= bottom {
            reached.insert(point)
            let below = Point(point.x, point.y + 1)
            if isSolid(below) { return point }
            if reached.contains(below) { return nil }
            point = below
        }
        return nil
    }

    private func bank(from shelf: Point, direction: Int) -> (x: Int, closed: Bool) {
        var x = shelf.x
        while !clay.contains(Point(x + direction, shelf.y)) {
            x += direction
            if !isSolid(Point(x, shelf.y + 1)) { return (x, false) }
        }
        return (x, true)
    }

    private func isSolid(_ point: Point) -> Bool {
        clay.contains(point) || settled.contains(point)
    }
}
