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
        var flowing: Set<Point> = [], still: Set<Point> = []
        // A stream supports water above it only when clay encloses the whole row.
        func fill(_ point: Point) -> Bool {
            if clay.contains(point) || still.contains(point) { return true }
            guard point.y <= depths.upperBound, flowing.insert(point).inserted else { return false }
            guard fill(Point(point.x, point.y + 1)) else { return false }
            func bank(in direction: Int) -> (x: Int, closed: Bool) {
                var x = point.x
                while !clay.contains(Point(x + direction, point.y)) {
                    x += direction
                    flowing.insert(Point(x, point.y))
                    if !fill(Point(x, point.y + 1)) { return (x, false) }
                }
                return (x, true)
            }
            let left = bank(in: -1), right = bank(in: 1)
            if left.closed && right.closed {
                for x in left.x...right.x { still.insert(Point(x, point.y)) }
                return true
            }
            return false
        }
        _ = fill(Point(500, 0))
        return (flowing.count { depths.contains($0.y) }, still.count { depths.contains($0.y) })
    }()

    public func solvePart1() -> Int { water.reached }
    public func solvePart2() -> Int { water.retained }
}
