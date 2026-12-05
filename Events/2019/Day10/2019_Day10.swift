import Foundation
import Utils

public final class AoC_2019_Day10 {
    private typealias Point = SIMD2<Int>
    private let asteroids: [Point]

    public init(_ input: Input) throws {
        asteroids = try input.wholeInput.lines.enumerated().flatMap { y, row in
            row.enumerated().compactMap { x, tile in tile == "#" ? Point(x, y) : nil }
        }
    }

    private func sightline(from station: Point, to asteroid: Point) -> Point {
        let delta = asteroid &- station
        let divisor = greatestCommonDivisor(abs(delta.x), abs(delta.y))
        return delta / divisor
    }

    private func targets(from station: Point) -> [Point: [Point]] {
        Dictionary(grouping: asteroids.filter { $0 != station }) { sightline(from: station, to: $0) }
    }

    private func distance(from a: Point, to b: Point) -> Int {
        abs(a.x - b.x) + abs(a.y - b.y)
    }

    package func visible(from station: SIMD2<Int>) -> Set<SIMD2<Int>> {
        Set(targets(from: station).values.compactMap { $0.min(by: { distance(from: station, to: $0) }) })
    }

    private lazy var station = asteroids.max(by: { targets(from: $0).count })!

    public func solvePart1() -> Int { targets(from: station).count }

    private lazy var vaporizationOrder: [Point] = {
        let rays = targets(from: station)
        func clockwiseAngle(_ ray: Point) -> Double {
            let angle = atan2(Double(ray.x), Double(-ray.y))
            return angle < 0 ? angle + 2 * .pi : angle
        }
        var queues = rays.keys.sorted { clockwiseAngle($0) < clockwiseAngle($1) }.map { ray in
            rays[ray]!.sorted { distance(from: station, to: $0) > distance(from: station, to: $1) }
        }
        var order: [Point] = []
        while order.count + 1 < asteroids.count {
            for i in queues.indices {
                if let target = queues[i].popLast() { order.append(target) }
            }
        }
        return order
    }()

    public func solvePart2(vaporized ordinal: Int) -> Int {
        let target = vaporizationOrder[ordinal - 1]
        return 100 * target.x + target.y
    }
}
