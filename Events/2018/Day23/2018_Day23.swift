import Collections
import Utils

public final class AoC_2018_Day23 {
    private typealias Point = SIMD3<Int>
    private struct Bot { let position: Point, radius: Int }
    private let bots: [Bot]

    public init(_ input: Input) throws {
        bots = try input.wholeInput.lines.map { line in
            let n = line.integers
            guard n.count == 4 else { throw ParseError() }
            return Bot(position: Point(n[0], n[1], n[2]), radius: n[3])
        }
    }

    public func solvePart1() -> Int {
        guard let strongest = bots.max(by: { $0.radius < $1.radius }) else { return 0 }
        return bots.count { ($0.position &- strongest.position).manhattanDistance <= strongest.radius }
    }

    private struct Cube {
        let corner: Point, size: Int

        func distance(to point: Point) -> Int {
            (0..<3).sum { axis in max(0, corner[axis] - point[axis], point[axis] - (corner[axis] + size - 1)) }
        }

        var octants: [Cube] {
            let half = size / 2
            return [0, half].flatMap { x in
                [0, half].flatMap { y in [0, half].map { z in Cube(corner: corner &+ Point(x, y, z), size: half) } }
            }
        }
    }

    private struct Candidate: Comparable {
        let cube: Cube, coverage: Int, distance: Int
        static func < (lhs: Self, rhs: Self) -> Bool {
            (-lhs.coverage, lhs.distance, lhs.cube.size) < (-rhs.coverage, rhs.distance, rhs.cube.size)
        }
        static func == (lhs: Self, rhs: Self) -> Bool {
            (lhs.coverage, lhs.distance, lhs.cube.size) == (rhs.coverage, rhs.distance, rhs.cube.size)
        }
    }

    public func solvePart2() -> Int {
        var minimum = Point.zero, maximum = Point.zero
        for bot in bots {
            for axis in 0..<3 {
                minimum[axis] = min(minimum[axis], bot.position[axis])
                maximum[axis] = max(maximum[axis], bot.position[axis])
            }
        }
        let extent = maximum &- minimum
        var size = 1
        while size <= max(extent.x, extent.y, extent.z) { size *= 2 }
        func candidate(for cube: Cube) -> Candidate {
            Candidate(cube: cube, coverage: bots.count { cube.distance(to: $0.position) <= $0.radius }, distance: cube.distance(to: .zero))
        }
        var cubes: Heap = [candidate(for: Cube(corner: minimum, size: size))]
        while let best = cubes.popMin() {
            if best.cube.size == 1 { return best.distance }
            for child in best.cube.octants { cubes.insert(candidate(for: child)) }
        }
        return 0
    }
}

private extension SIMD3<Int> {
    var manhattanDistance: Int { abs(x) + abs(y) + abs(z) }
}
