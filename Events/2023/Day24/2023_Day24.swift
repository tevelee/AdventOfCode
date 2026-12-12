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
        hailstones.allPairs().count { first, second in
            first.crossesPathInXYPlane(of: second, within: range)
        }
    }

    public func solvePart2() -> Int {
        // In the first hailstone's frame, the rock passes through the origin.
        let reference = hailstones[0]
        let relative = hailstones.map {
            Trajectory(position: $0.position - reference.position, velocity: $0.velocity - reference.velocity)
        }
        guard relative.count >= 3,
              let rock = relative[1].rockTrajectory(with: relative[2]) ?? Trajectory.solveRock(in: relative.dropFirst()),
              relative.allSatisfy(rock.collides) else {
            preconditionFailure("Could not determine the rock's trajectory")
        }
        let position = rock.position + reference.position
        withPuzzleTrace { print("Rock position", position) }
        return Int(position.x + position.y + position.z)
    }
}

private struct Trajectory {
    let position, velocity: Vector

    func crossesPathInXYPlane(of other: Self, within area: ClosedRange<Double>) -> Bool {
        let separation = other.position - position
        guard let times = solve2x2(
            (velocity.x, velocity.y), (-other.velocity.x, -other.velocity.y), equals: (separation.x, separation.y)
        ) else { return false }
        let time = Double(times.xNumerator) / Double(times.denominator)
        let otherTime = Double(times.yNumerator) / Double(times.denominator)
        guard time >= 0, otherTime >= 0 else { return false }
        let x = Double(position.x) + time * Double(velocity.x)
        let y = Double(position.y) + time * Double(velocity.y)
        return area.contains(x) && area.contains(y)
    }

    func rockTrajectory(with other: Self) -> Self? {
        // Each path and the origin define a plane. Crossing the other plane fixes the collision time.
        guard let start = crossingPlane(normal: other.position.cross(other.velocity)),
              let end = other.crossingPlane(normal: position.cross(velocity)),
              start.time != end.time else { return nil }
        return start.trajectory(to: end)
    }

    private func crossingPlane(normal: Vector) -> Collision? {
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

private extension Trajectory {
    enum Unknown { case x, y, z, vx, vy, vz }

    static func solveRock(in hailstones: ArraySlice<Self>) -> Self? {
        // In the reference frame r × u = 0 for the rock. Expanding (r - p) × (u - v) = 0
        // for each hailstone gives three linear equations: r × v + p × u = p × v.
        let equations = try? LinearSystem<Unknown> { rock in
            let x = rock(.x), y = rock(.y), z = rock(.z)
            let vx = rock(.vx), vy = rock(.vy), vz = rock(.vz)
            for stone in hailstones {
                let p = stone.position, v = stone.velocity, rhs = p.cross(v)
                v.z * y - v.y * z + p.y * vz - p.z * vy == rhs.x
                v.x * z - v.z * x + p.z * vx - p.x * vz == rhs.y
                v.y * x - v.x * y + p.x * vy - p.y * vx == rhs.z
            }
        }
        guard var equations else { return nil }
        func value(_ unknown: Unknown) -> Int128? {
            guard case let .unique(values) = equations.solution(for: unknown) else { return nil }
            return Int128(exactly: values[0])
        }
        guard let x = value(.x), let y = value(.y), let z = value(.z),
              let vx = value(.vx), let vy = value(.vy), let vz = value(.vz) else { return nil }
        return Self(position: Vector(x: x, y: y, z: z), velocity: Vector(x: vx, y: vy, z: vz))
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
