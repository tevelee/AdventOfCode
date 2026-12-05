import Utils

public final class AoC_2017_Day11 {
    private let finalDistance: Int
    private let furthestDistance: Int

    public init(_ input: Input) throws {
        var position = SIMD3<Int>.zero, furthest = 0
        for direction in try input.wholeInput.split(whereSeparator: { $0 == "," || $0.isWhitespace }) {
            let step: SIMD3<Int> = switch direction {
            case "n": [0, 1, -1]
            case "ne": [1, 0, -1]
            case "se": [1, -1, 0]
            case "s": [0, -1, 1]
            case "sw": [-1, 0, 1]
            case "nw": [-1, 1, 0]
            default: throw ParseError()
            }
            position = position &+ step
            furthest = max(furthest, position.hexDistance)
        }
        finalDistance = position.hexDistance
        furthestDistance = furthest
    }

    public func solvePart1() -> Int { finalDistance }
    public func solvePart2() -> Int { furthestDistance }
}

private extension SIMD3<Int> {
    var hexDistance: Int { Swift.max(abs(x), abs(y), abs(z)) }
}
