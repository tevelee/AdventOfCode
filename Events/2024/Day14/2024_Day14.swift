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
        // The picture has a 31 × 33 rectangular frame. Its top edge requires
        // at least 31 robots on the same row, whichever column it starts in.
        let frameWidth = 31, frameHeight = 33
        guard width >= frameWidth, height >= frameHeight else { return 0 }
        let possibleRowPhases = (0..<height).map { phase in
            var counts = Array(repeating: 0, count: height)
            for robot in robots {
                let row = nonNegativeModulo(of: robot.position.y + phase * robot.velocity.y, by: height)
                counts[row] += 1
            }
            return counts.contains { $0 >= frameWidth }
        }
        for time in 0..<lowestCommonMultiple(width, height) where possibleRowPhases[time % height] {
            let occupied = Set(robots.map { $0.position(after: time, width: width, height: height) })
            for corner in occupied where corner.x + frameWidth <= width && corner.y + frameHeight <= height {
                let bottom = corner.y + frameHeight - 1
                let right = corner.x + frameWidth - 1
                if (corner.x...right).allSatisfy({ occupied.contains(SIMD2($0, corner.y)) && occupied.contains(SIMD2($0, bottom)) }),
                   (corner.y...bottom).allSatisfy({ occupied.contains(SIMD2(corner.x, $0)) && occupied.contains(SIMD2(right, $0)) }) {
                    return time
                }
            }
        }
        return 0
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
