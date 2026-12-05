import Utils

public final class AoC_2018_Day11 {
    private let serial: Int
    private let side = 300

    public init(_ input: Input) throws {
        guard let serial = try input.wholeInput.integers.first else { throw ParseError() }
        self.serial = serial
    }

    package func powerLevel(x: Int, y: Int) -> Int {
        let rack = x + 10
        return ((rack * y + serial) * rack / 100) % 10 - 5
    }

    private lazy var summedArea: [Int] = {
        let stride = side + 1
        var totals = Array(repeating: 0, count: stride * stride)
        for y in 1...side {
            var row = 0
            for x in 1...side {
                row += powerLevel(x: x, y: y)
                totals[y * stride + x] = totals[(y - 1) * stride + x] + row
            }
        }
        return totals
    }()

    private func strongest(sizes: ClosedRange<Int>) -> (x: Int, y: Int, size: Int) {
        let totals = summedArea, stride = side + 1
        var best = (x: 0, y: 0, size: 0), bestPower = Int.min
        for size in sizes {
            for y in 0...side - size {
                for x in 0...side - size {
                    let top = y * stride + x, bottom = top + size * stride
                    let power = totals[bottom + size] - totals[bottom] - totals[top + size] + totals[top]
                    if power > bestPower { best = (x + 1, y + 1, size); bestPower = power }
                }
            }
        }
        return best
    }

    public func solvePart1() -> String {
        let square = strongest(sizes: 3...3)
        return "\(square.x),\(square.y)"
    }

    public func solvePart2() -> String {
        let square = strongest(sizes: 1...side)
        return "\(square.x),\(square.y),\(square.size)"
    }
}
