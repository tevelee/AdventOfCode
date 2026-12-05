import Utils

public final class AoC_2018_Day1 {
    private let changes: [Int]

    public init(_ input: Input) throws { changes = try input.wholeInput.integers }
    public func solvePart1() -> Int { changes.sum() }

    public func solvePart2() -> Int {
        guard !changes.isEmpty else { return 0 }
        var seen: Set<Int> = [0], frequency = 0
        repeat {
            for change in changes {
                frequency += change
                if !seen.insert(frequency).inserted { return frequency }
            }
        } while true
    }
}
