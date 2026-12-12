
public final class AoC_2021_Day6: Puzzle {
    private let initialTimers: [Int]

    public convenience init(_ input: Input) throws {
        try self.init(input.wholeInput)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ input: String) {
        initialTimers = input
            .trimmingCharacters(in: .newlines)
            .split(separator: ",")
            .map(String.init)
            .compactMap(Int.init)
    }

    public func solvePart1() -> Int {
        population(after: 80)
    }

    public func solvePart2() -> Int {
        population(after: 256)
    }

    private func population(after days: Int) -> Int {
        var fishByTimer = Array(repeating: 0, count: 9)
        for timer in initialTimers { fishByTimer[timer] += 1 }
        // A spawning bucket becomes the newborns' bucket as the timer wheel advances.
        for day in 0..<days {
            let spawning = fishByTimer[day % 9]
            let resetTimerBucket = (day + 7) % 9
            fishByTimer[resetTimerBucket] += spawning
        }
        return fishByTimer.sum()
    }
}
