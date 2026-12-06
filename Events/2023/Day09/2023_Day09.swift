private import Algorithms

public final class AoC_2023_Day9: Puzzle {
    private let entries: AnyAsyncSequence<[Int]>

    public init(_ input: Input) {
        entries = input.lines.map(\.integers).eraseToAnyAsyncSequence()
    }

    public func solvePart1() async throws -> Int {
        try await entries.sum(of: extrapolateNext)
    }

    public func solvePart2() async throws -> Int {
        try await entries.sum { history in extrapolateNext(in: history.reversed()) }
    }

    private func extrapolateNext(in history: [Int]) -> Int {
        var row = history
        var nextValue = 0
        while !row.allSatisfy({ $0 == 0 }) {
            nextValue += row.last!
            row = row.adjacentPairs().map { previous, next in next - previous }
        }
        return nextValue
    }
}
