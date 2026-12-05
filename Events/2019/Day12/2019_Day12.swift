import Utils

public final class AoC_2019_Day12 {
    private let moons: [SIMD3<Int>]

    public init(_ input: Input) throws {
        moons = try input.wholeInput.lines.map { line in
            let (x, y, z) = try line.integers.elements()
            return SIMD3(x, y, z)
        }
    }

    // Gravity on one axis is independent of the other two.
    private struct Axis: Equatable {
        var positions, velocities: [Int]

        mutating func step() {
            for i in positions.indices {
                for j in (i + 1)..<positions.count {
                    let pull = (positions[j] - positions[i]).signum()
                    velocities[i] += pull
                    velocities[j] -= pull
                }
            }
            for i in positions.indices { positions[i] += velocities[i] }
        }

        func period() -> Int {
            var axis = self, steps = 0
            repeat { axis.step(); steps += 1 } while axis != self
            return steps
        }
    }

    private func axes(initialVelocities: [SIMD3<Int>]? = nil, after steps: Int = 0) -> [Axis] {
        (0..<3).map { coordinate in
            var axis = Axis(positions: moons.map { $0[coordinate] },
                            velocities: initialVelocities?.map { $0[coordinate] } ?? Array(repeating: 0, count: moons.count))
            for _ in 0..<steps { axis.step() }
            return axis
        }
    }

    package func positions(after steps: Int, initialVelocities: [SIMD3<Int>]) -> [SIMD3<Int>] {
        let axes = axes(initialVelocities: initialVelocities, after: steps)
        return moons.indices.map { SIMD3(axes[0].positions[$0], axes[1].positions[$0], axes[2].positions[$0]) }
    }

    public func solvePart1(steps: Int) -> Int {
        let axes = axes(after: steps)
        return moons.indices.sum { moon in
            axes.sum { abs($0.positions[moon]) } * axes.sum { abs($0.velocities[moon]) }
        }
    }

    public func solvePart2() -> Int { axes().lowestCommonMultiple { $0.period() } }
}
