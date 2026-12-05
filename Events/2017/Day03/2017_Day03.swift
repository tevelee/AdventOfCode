import Utils

public final class AoC_2017_Day3 {
    private let square: Int

    public init(_ input: Input) throws {
        guard let square = try input.wholeInput.integers.first, square > 0 else { throw ParseError() }
        self.square = square
    }

    public func solvePart1() -> Int {
        guard square > 1 else { return 0 }
        var radius = 1
        while (2 * radius + 1) * (2 * radius + 1) < square { radius += 1 }
        let corner = (2 * radius + 1) * (2 * radius + 1)
        let offset = (corner - square) % (2 * radius)
        return radius + abs(offset - radius)
    }

    package func neighborSums(count: Int) -> [Int] {
        Array(Spiral().prefix(count))
    }

    public func solvePart2() -> Int {
        Spiral().first { $0 > square }!
    }
}

private struct Spiral: Sequence, IteratorProtocol {
    private var values: [SIMD2<Int>: Int] = [:]
    private var position = SIMD2<Int>.zero
    private var heading = SIMD2<Int>(0, -1)

    mutating func next() -> Int? {
        if values.isEmpty {
            values[position] = 1
            return 1
        }
        let left = SIMD2(-heading.y, heading.x)
        if values[position &+ left] == nil { heading = left }
        position = position &+ heading
        var sum = 0
        for y in -1...1 {
            for x in -1...1 {
                sum += values[position &+ SIMD2(x, y), default: 0]
            }
        }
        values[position] = sum
        return sum
    }
}
