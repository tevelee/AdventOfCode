import Utils

public final class AoC_2021_Day5 {
    private let lines: Lines

    public init(_ input: Input) {
        lines = input.lines.filter { !$0.isEmpty }.eraseToAnyAsyncSequence()
    }

    public convenience init(_ inputFileURL: URL) {
        self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ input: String) {
        lines = input.lines.async.eraseToAnyAsyncSequence()
    }

    public func solvePart1() async throws -> Int {
        try await overlapCount { $0.isHorizontal || $0.isVertical }
    }

    public func solvePart2() async throws -> Int {
        try await overlapCount { $0.isHorizontal || $0.isVertical || $0.isDiagonal }
    }

    private func overlapCount(where include: (VentLine) -> Bool) async throws -> Int {
        var ventsAtPoint: [Point: Int] = [:]
        for try await vent in lines.map(VentLine.init) where include(vent) {
            for point in vent.points {
                ventsAtPoint[point, default: 0] += 1
            }
        }
        return ventsAtPoint.values.count { $0 >= 2 }
    }
}

private struct Point: Hashable {
    let x: Int
    let y: Int
}

private struct VentLine {
    let start: Point
    let end: Point

    init(_ line: String) throws(DestructuringError) {
        let (x1, y1, x2, y2) = try line.lazyIntegers.elements()
        start = Point(x: x1, y: y1)
        end = Point(x: x2, y: y2)
    }

    var isHorizontal: Bool { start.y == end.y }
    var isVertical: Bool { start.x == end.x }
    var isDiagonal: Bool { abs(end.x - start.x) == abs(end.y - start.y) }

    var points: some Sequence<Point> {
        let dx = end.x - start.x
        let dy = end.y - start.y
        let steps = max(abs(dx), abs(dy))
        return (0...steps).lazy.map { step in
            Point(x: start.x + step * dx.signum(), y: start.y + step * dy.signum())
        }
    }
}
