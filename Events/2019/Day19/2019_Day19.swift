import Utils

public final class AoC_2019_Day19 {
    private let program: [Int]

    public convenience init(_ input: Input) throws { try self.init(program: input.wholeInput.integers) }
    package init(program: [Int]) { self.program = program }

    private func isPulled(x: Int, y: Int) -> Bool {
        var drone = IntcodeComputer(program, input: [x, y])
        return drone.nextEvent() == .output(1)
    }

    public func solvePart1(scanSize: Int) -> Int {
        (0..<scanSize).sum { y in (0..<scanSize).count { isPulled(x: $0, y: y) } }
    }

    public func solvePart2(squareSize: Int) -> Int {
        guard squareSize > 0 else { return 0 }
        let span = squareSize - 1
        // Expanding the survey lets us skip a row whose beam is still narrower than a single point.
        var bound = squareSize
        while true {
            var left = 0
            for bottom in span...bound {
                var x = left
                while x <= bound && !isPulled(x: x, y: bottom) { x += 1 }
                guard x <= bound else { continue }
                left = x
                let top = bottom - span
                if isPulled(x: left + span, y: top) { return 10_000 * left + top }
            }
            bound *= 2
        }
    }
}
