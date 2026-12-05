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
        var left = 0, bottom = span
        while true {
            while !isPulled(x: left, y: bottom) { left += 1 }
            let top = bottom - span
            if isPulled(x: left + span, y: top) { return 10_000 * left + top }
            bottom += 1
        }
    }
}
