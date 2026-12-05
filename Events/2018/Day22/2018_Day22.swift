import Collections
import Utils

public final class AoC_2018_Day22 {
    private typealias Point = SIMD2<Int>
    private let depth: Int
    private let target: Point
    private var erosion: [Point: Int] = [:]

    public init(_ input: Input) throws {
        let (depth, x, y) = try input.wholeInput.integers.elements()
        self.depth = depth
        target = Point(x, y)
    }

    package func erosionLevel(x: Int, y: Int) -> Int {
        let point = Point(x, y)
        if let level = erosion[point] { return level }
        let geologicalIndex: Int
        if point == target || point == .zero { geologicalIndex = 0 }
        else if x == 0 { geologicalIndex = y * 48_271 }
        else if y == 0 { geologicalIndex = x * 16_807 }
        else { geologicalIndex = erosionLevel(x: x - 1, y: y) * erosionLevel(x: x, y: y - 1) }
        let level = (geologicalIndex + depth) % 20_183
        erosion[point] = level
        return level
    }

    public func solvePart1() -> Int {
        (0...target.y).sum { y in (0...target.x).sum { x in erosionLevel(x: x, y: y) % 3 } }
    }

    // Each terrain forbids precisely one item: rocky forbids neither, wet forbids
    // the torch, and narrow forbids climbing gear.
    private enum Equipment: Int, CaseIterable { case neither = 0, torch = 1, climbingGear = 2 }
    private struct Traveler: Hashable { let point: Point, equipment: Equipment }
    private struct Route: Comparable {
        let traveler: Traveler, minutes: Int, estimate: Int
        static func < (lhs: Self, rhs: Self) -> Bool { (lhs.estimate, -lhs.minutes) < (rhs.estimate, -rhs.minutes) }
    }

    public func solvePart2() -> Int {
        let start = Traveler(point: .zero, equipment: .torch), goal = Traveler(point: target, equipment: .torch)
        var times = [start: 0], queue: Heap<Route> = []
        func enqueue(_ traveler: Traveler, minutes: Int) {
            guard minutes < times[traveler, default: Int.max] else { return }
            times[traveler] = minutes
            let walking = abs(traveler.point.x - target.x) + abs(traveler.point.y - target.y)
            queue.insert(Route(traveler: traveler, minutes: minutes, estimate: minutes + walking + (traveler.equipment == .torch ? 0 : 7)))
        }
        queue.insert(Route(traveler: start, minutes: 0, estimate: target.x + target.y))
        let steps: [Point] = [[0,-1], [1,0], [0,1], [-1,0]]
        while let route = queue.popMin() {
            let traveler = route.traveler, point = traveler.point
            guard times[traveler] == route.minutes else { continue }
            if traveler == goal { return route.minutes }
            let terrain = erosionLevel(x: point.x, y: point.y) % 3
            for equipment in Equipment.allCases where equipment != traveler.equipment && equipment.rawValue != terrain {
                enqueue(Traveler(point: point, equipment: equipment), minutes: route.minutes + 7)
            }
            for step in steps {
                let next = point &+ step
                guard next.x >= 0, next.y >= 0, erosionLevel(x: next.x, y: next.y) % 3 != traveler.equipment.rawValue else { continue }
                enqueue(Traveler(point: next, equipment: traveler.equipment), minutes: route.minutes + 1)
            }
        }
        return 0
    }
}
