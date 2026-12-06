import Utils

public final class AoC_2024_Day14: Puzzle {
    private let robots: [Robot]

    public init(_ input: Input) throws {
        robots = try input.wholeInput.lines.compactMap { line in
            guard let match = line.wholeMatch(of: /p=(?<px>\d+),(?<py>\d+) v=(?<vx>\-?\d+),(?<vy>\-?\d+)/),
                let px = Int(match.px), let py = Int(match.py), let vx = Int(match.vx), let vy = Int(match.vy) else { return nil }
            return Robot(position: SIMD2(px, py), velocity: SIMD2(vx, vy))
        }
    }

    public func solvePart1(width: Int, height: Int) -> Int {
        var quadrants = [0, 0, 0, 0]
        for robot in robots {
            let position = robot.position(after: 100, width: width, height: height)
            guard position.x != width / 2, position.y != height / 2 else { continue }
            let column = position.x < width / 2 ? 0 : 1
            let row = position.y < height / 2 ? 0 : 1
            quadrants[row * 2 + column] += 1
        }
        return quadrants.product()
    }

    public func solvePart2(width: Int, height: Int) -> Int {
        let frameWidth = 31, frameHeight = 33
        guard width >= frameWidth, height >= frameHeight else { return 0 }
        let rows = alignmentSchedule(on: \.y, period: height, minimumRobots: frameWidth)
        let columns = alignmentSchedule(on: \.x, period: width, minimumRobots: frameHeight)
        let candidates = rows.intersection(columns)
        return candidates.events(in: 0..<candidates.period).first { time in
            let occupied = Set(robots.map { $0.position(after: time, width: width, height: height) })
            return occupied.contains { corner in
                let bottom = corner.y + frameHeight - 1
                let right = corner.x + frameWidth - 1
                return right < width && bottom < height
                    && (corner.x...right).allSatisfy { occupied.contains(SIMD2($0, corner.y)) && occupied.contains(SIMD2($0, bottom)) }
                    && (corner.y...bottom).allSatisfy { occupied.contains(SIMD2(corner.x, $0)) && occupied.contains(SIMD2(right, $0)) }
            }
        } ?? 0
    }

    private func alignmentSchedule(on axis: KeyPath<SIMD2<Int>, Int>, period: Int, minimumRobots: Int) -> EventSchedule {
        let motion = robots.map { ($0.position[keyPath: axis], $0.velocity[keyPath: axis]) }
        let phases = (0..<period).filter { time in
            var counts = Array(repeating: 0, count: period)
            for (position, velocity) in motion {
                let coordinate = nonNegativeModulo(of: position + time * velocity, by: period)
                counts[coordinate] += 1
                if counts[coordinate] == minimumRobots { return true }
            }
            return false
        }
        return EventSchedule(hits: phases, period: period)
    }
}

private struct Robot {
    let position: SIMD2<Int>
    let velocity: SIMD2<Int>

    func position(after seconds: Int, width: Int, height: Int) -> SIMD2<Int> {
        SIMD2(
            nonNegativeModulo(of: position.x + seconds * velocity.x, by: width),
            nonNegativeModulo(of: position.y + seconds * velocity.y, by: height)
        )
    }
}
