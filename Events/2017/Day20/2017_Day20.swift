import Utils

public final class AoC_2017_Day20 {
    private let particles: [Particle]

    public init(_ input: Input) throws { particles = try input.wholeInput.lines.map(Particle.init) }

    public func solvePart1() -> Int {
        particles.indices.min { particles[$0].eventualDistance < particles[$1].eventualDistance } ?? 0
    }

    public func solvePart2() -> Int {
        var collisions: [Int: [(Int, Int)]] = [:]
        for (i, j) in particles.indices.allPairs() {
            if let time = particles[i].firstCollision(with: particles[j]) {
                collisions[time, default: []].append((i, j))
            }
        }
        var remaining = Set(particles.indices)
        for time in collisions.keys.sorted() {
            var removed: Set<Int> = []
            for (i, j) in collisions[time]! where remaining.contains(i) && remaining.contains(j) {
                removed.insert(i)
                removed.insert(j)
            }
            remaining.subtract(removed)
        }
        return remaining.count
    }
}

private struct Particle {
    let position, velocity, acceleration: [Int]

    init(_ line: String) throws {
        let values = line.integers
        guard values.count == 9 else { throw ParseError() }
        position = Array(values[0..<3])
        velocity = Array(values[3..<6])
        acceleration = Array(values[6..<9])
    }

    // Twice the Manhattan distance eventually has constant signs on all three axes.
    var eventualDistance: (Int, Int, Int) {
        var quadratic = 0, linear = 0, constant = 0
        for axis in 0..<3 {
            let sign = [acceleration[axis], velocity[axis], position[axis]].first { $0 != 0 }?.signum() ?? 0
            quadratic += sign * acceleration[axis]
            linear += sign * (acceleration[axis] + 2 * velocity[axis])
            constant += sign * 2 * position[axis]
        }
        return (quadratic, linear, constant)
    }

    func firstCollision(with other: Self) -> Int? {
        var candidates: Set<Int>?
        for axis in 0..<3 {
            let a = acceleration[axis] - other.acceleration[axis]
            let b = a + 2 * (velocity[axis] - other.velocity[axis])
            let c = 2 * (position[axis] - other.position[axis])
            if a == 0 && b == 0 && c == 0 { continue }
            let times = Self.nonnegativeRoots(a, b, c)
            if times.isEmpty { return nil }
            candidates = candidates.map { $0.intersection(times) } ?? times
            if candidates?.isEmpty == true { return nil }
        }
        return candidates == nil ? 0 : candidates?.min()
    }

    private static func nonnegativeRoots(_ a: Int, _ b: Int, _ c: Int) -> Set<Int> {
        if a == 0 { return b != 0 && (-c).isMultiple(of: b) && -c / b >= 0 ? [-c / b] : [] }
        let discriminant = b * b - 4 * a * c
        guard discriminant >= 0 else { return [] }
        let root = Int(Double(discriminant).squareRoot())
        guard root * root == discriminant else { return [] }
        return Set([-b - root, -b + root].filter { $0.isMultiple(of: 2 * a) }.map { $0 / (2 * a) }.filter { $0 >= 0 })
    }
}
