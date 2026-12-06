public final class AoC_2021_Day17: Puzzle {
    private let targetX: ClosedRange<Int>
    private let targetY: ClosedRange<Int>
    private lazy var hits = successfulThrows()

    public convenience init(_ input: Input) throws {
        self.init(try input.wholeInput)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ input: String) {
        let dimensions = input.trimmingCharacters(in: .whitespacesAndNewlines)
            .wholeMatch(of: /target area: x=(-?\d+)\.\.(-?\d+), y=(-?\d+)\.\.(-?\d+)/)!.output
        targetX = Int(dimensions.1)!...Int(dimensions.2)!
        targetY = Int(dimensions.3)!...Int(dimensions.4)!
    }

    public func solvePart1() -> Int {
        hits.peakHeight
    }

    public func solvePart2() -> Int {
        hits.count
    }

    private func successfulThrows() -> (peakHeight: Int, count: Int) {
        // At step t, 2y = t * (2 * initialVelocityY - t + 1).
        // For nonzero y, the last possible hit is therefore at step 2 * abs(y).
        let verticalLimit = 2 * max(abs(targetY.lowerBound), abs(targetY.upperBound))
        let horizontalLimit = max(abs(targetX.lowerBound), abs(targetX.upperBound))
        let lastStep = max(verticalLimit, targetY.contains(0) ? max(1, horizontalLimit) : 0)
        var highestVelocity = 0
        var count = 0

        for initialX in min(0, targetX.lowerBound)...max(0, targetX.upperBound) {
            var x = 0
            var velocityX = initialX
            var verticalHits: Set<Int> = []
            for step in 1...lastStep {
                x += velocityX
                velocityX -= velocityX.signum()
                guard targetX.contains(x) else {
                    if velocityX == 0 { break }
                    continue
                }
                precondition(velocityX != 0 || !targetY.contains(0), "This target admits infinitely many launch velocities")
                guard let velocities = initialVerticalVelocities(hittingTargetAt: step) else { continue }
                verticalHits.formUnion(velocities)
                highestVelocity = max(highestVelocity, velocities.upperBound)
            }
            count += verticalHits.count
        }
        return (highestVelocity * (highestVelocity + 1) / 2, count)
    }

    private func initialVerticalVelocities(hittingTargetAt step: Int) -> ClosedRange<Int>? {
        let fall = step * (step - 1) / 2
        let lowest = Int(ceil(Double(targetY.lowerBound + fall) / Double(step)))
        let highest = Int(floor(Double(targetY.upperBound + fall) / Double(step)))
        return lowest <= highest ? lowest...highest : nil
    }
}
