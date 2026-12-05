
public final class AoC_2021_Day6 {
    private let initialTimers: [Int]

    public convenience init(_ input: Input) throws {
        self.init(try input.wholeInput)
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
        for _ in 0..<days {
            let spawning = fishByTimer.removeFirst()
            fishByTimer[6] += spawning
            fishByTimer.append(spawning)
        }
        return fishByTimer.sum()
    }
}
