import Utils

public final class AoC_2017_Day17 {
    private let steps: Int

    public init(_ input: Input) throws {
        guard let steps = try input.wholeInput.integers.first, steps >= 0 else { throw ParseError() }
        self.steps = steps
    }

    package func buffer(after insertions: Int) -> [Int] {
        var buffer = [0], position = 0
        for value in 0..<insertions {
            position = (position + steps) % buffer.count + 1
            buffer.insert(value + 1, at: position)
        }
        return buffer
    }

    public func solvePart1() -> Int {
        let buffer = buffer(after: 2017)
        return buffer[(buffer.firstIndex(of: 2017)! + 1) % buffer.count]
    }

    public func solvePart2(insertions: Int) -> Int {
        var size = 1, position = 0, afterZero = 0
        while size <= insertions {
            position = (position + steps) % size + 1
            if position == 1 { afterZero = size }
            size += 1
            // Until the next wrap the insertion position advances by steps + 1.
            if steps > 0 {
                let skipped = min(insertions + 1 - size, (size - position - 1) / steps)
                position += skipped * (steps + 1)
                size += skipped
            }
        }
        return afterZero
    }
}
