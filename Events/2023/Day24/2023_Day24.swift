import Utils

public final class AoC_2023_Day24: Puzzle {
    private let hailstones: [Trajectory]

    public init(_ input: Input) throws {
        hailstones = try input.wholeInput.lines.map { line in
            let (position, velocity) = try line.components(separatedBy: " @ ").elements()
            return try Trajectory(position: Vector(position), velocity: Vector(velocity))
        }
    }

    public func solvePart1(_ range: ClosedRange<Double>) -> Int {
        var intersections = 0
        for (index, first) in hailstones.enumerated() {
            for second in hailstones[(index + 1)...] {
                let separation = second.position - first.position
                let determinant = first.velocity.cross(second.velocity).z
                guard determinant != 0 else { continue }
                let firstTime = Double(separation.cross(second.velocity).z) / Double(determinant)
                let secondTime = Double(separation.cross(first.velocity).z) / Double(determinant)
                guard firstTime >= 0, secondTime >= 0 else { continue }
                let x = Double(first.position.x) + firstTime * Double(first.velocity.x)
                let y = Double(first.position.y) + firstTime * Double(first.velocity.y)
                if range.contains(x) && range.contains(y) { intersections += 1 }
            }
        }
        return intersections
    }

    public func solvePart2() -> Int {
        // In the first hailstone's frame, the rock passes through the origin.
        // Each other hailstone defines a plane containing its own trajectory
        // and the origin. Its crossing of another such plane is a rock collision.
        let reference = hailstones[0]
        let relative = hailstones.map {
            Trajectory(position: $0.position - reference.position, velocity: $0.velocity - reference.velocity)
        }
        for (index, first) in relative.enumerated() {
            let firstNormal = first.position.cross(first.velocity)
            for second in relative[(index + 1)...] {
                let secondNormal = second.position.cross(second.velocity)
                guard let start = first.crossingPlane(normal: secondNormal),
                      let end = second.crossingPlane(normal: firstNormal),
                      start.time != end.time,
                      let rock = start.trajectory(to: end),
                      relative.allSatisfy(rock.collides) else { continue }
                let position = rock.position + reference.position
                withPuzzleTrace { print("Rock position", position) }
                return Int(position.x + position.y + position.z)
            }
        }
        preconditionFailure("Could not determine the rock's trajectory")
    }
}

private struct Trajectory {
    let position, velocity: Vector

    func crossingPlane(normal: Vector) -> Collision? {
        // A point lies in the plane when (position + time * velocity) · normal = 0.
        guard let time = CollisionTime(-position.dot(normal), velocity.dot(normal)) else { return nil }
        return Collision(hailstone: self, time: time)
    }

    func collides(with other: Self) -> Bool {
        let separation = other.position - position
        let closingVelocity = velocity - other.velocity
        if closingVelocity == .zero { return separation == .zero }
        return separation.cross(closingVelocity) == .zero && separation.dot(closingVelocity) >= 0
    }
}

private struct CollisionTime: Equatable {
    let numerator, denominator: Int128

    init?(_ numerator: Int128, _ denominator: Int128) {
        guard denominator != 0, numerator == 0 || (numerator < 0) == (denominator < 0) else { return nil }
        var a = abs(numerator), b = abs(denominator)
        while b != 0 { (a, b) = (b, a % b) }
        self.numerator = abs(numerator) / a
        self.denominator = abs(denominator) / a
    }
}

private struct Collision {
    let hailstone: Trajectory
    let time: CollisionTime

    func trajectory(to other: Collision) -> Trajectory? {
        // Express both collision times in common units so the displacement
        // and elapsed time can be divided exactly, even for fractional times.
        let scale = time.denominator * other.time.denominator
        let start = time.numerator * other.time.denominator
        let end = other.time.numerator * time.denominator
        let displacement = (other.hailstone.position - hailstone.position) * scale
            + other.hailstone.velocity * end - hailstone.velocity * start
        guard let velocity = displacement.dividedExactly(by: end - start),
              let offset = ((hailstone.velocity - velocity) * time.numerator).dividedExactly(by: time.denominator)
        else { return nil }
        return Trajectory(position: hailstone.position + offset, velocity: velocity)
    }
}

private struct Vector: Equatable {
    let x, y, z: Int128

    static let zero = Self(x: 0, y: 0, z: 0)

    static func + (lhs: Self, rhs: Self) -> Self {
        Self(x: lhs.x + rhs.x, y: lhs.y + rhs.y, z: lhs.z + rhs.z)
    }

    static func - (lhs: Self, rhs: Self) -> Self {
        Self(x: lhs.x - rhs.x, y: lhs.y - rhs.y, z: lhs.z - rhs.z)
    }

    static func * (lhs: Self, rhs: Int128) -> Self {
        Self(x: lhs.x * rhs, y: lhs.y * rhs, z: lhs.z * rhs)
    }

    func dividedExactly(by divisor: Int128) -> Self? {
        guard x % divisor == 0, y % divisor == 0, z % divisor == 0 else { return nil }
        return Self(x: x / divisor, y: y / divisor, z: z / divisor)
    }

    func dot(_ other: Self) -> Int128 {
        x * other.x + y * other.y + z * other.z
    }

    func cross(_ other: Self) -> Self {
        Self(x: y * other.z - z * other.y, y: z * other.x - x * other.z, z: x * other.y - y * other.x)
    }
}

private extension Vector {
    init(_ text: String) throws {
        (x, y, z) = try text.integers.map { Int128($0) }.elements()
    }
}
