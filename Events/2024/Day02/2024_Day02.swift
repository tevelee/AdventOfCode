import Utils

public final class AoC_2024_Day2: Puzzle {
    private let reports: AnyAsyncSequence<[Int]>

    public init(_ input: Input) {
        reports = input.lines.map(\.integers).eraseToAnyAsyncSequence()
    }

    public func solvePart1() async throws -> Int {
        try await reports.count { $0.isSafe() }
    }

    public func solvePart2() async throws -> Int {
        try await reports.count { levels in
            levels.indices.contains { levels.isSafe(omitting: $0) }
        }
    }
}

private extension [Int] {
    func isSafe(omitting skipped: Index? = nil) -> Bool {
        var previous: Int?
        var allowedSteps: ClosedRange<Int>?
        for index in indices where index != skipped {
            let level = self[index]
            if let previous {
                let steps = allowedSteps ?? (level > previous ? 1...3 : -3 ... -1)
                let (change, overflow) = level.subtractingReportingOverflow(previous)
                guard !overflow, steps.contains(change) else { return false }
                allowedSteps = steps
            }
            previous = level
        }
        return true
    }
}
