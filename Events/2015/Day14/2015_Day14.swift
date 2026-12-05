import Utils

public final class AoC_2015_Day14 {
    private let racers: [Reindeer]

    public init(_ input: Input) throws {
        racers = try input.wholeInput.lines.map(Reindeer.init)
    }

    private struct Reindeer {
        let speed, flying, resting: Int

        init(_ line: String) throws { (speed, flying, resting) = try line.integers.elements() }

        func distance(after seconds: Int) -> Int {
            let (cycles, remainder) = seconds.quotientAndRemainder(dividingBy: flying + resting)
            return speed * (cycles * flying + min(remainder, flying))
        }
    }

    public func solvePart1(seconds: Int) -> Int { racers.maxValue { $0.distance(after: seconds) } ?? 0 }

    public func solvePart2(seconds: Int) -> Int {
        var scores = Array(repeating: 0, count: racers.count)
        for second in 0..<seconds {
            let distances = racers.map { $0.distance(after: second + 1) }
            let lead = distances.max()
            for index in racers.indices where distances[index] == lead { scores[index] += 1 }
        }
        return scores.max() ?? 0
    }
}
