import Collections
import Utils

public final class AoC_2018_Day9 {
    private let players, lastMarble: Int

    public init(_ input: Input) throws {
        (players, lastMarble) = try input.wholeInput.integers.elements()
        guard players > 0 else { throw ParseError() }
    }

    public func solvePart1() -> Int { winningScore(through: lastMarble) }
    public func solvePart2() -> Int { winningScore(through: 100 * lastMarble) }

    private func winningScore(through last: Int) -> Int {
        var scores = Array(repeating: 0, count: players)
        var circle: Deque<Int> = [0]
        for turn in 0..<last {
            let marble = turn + 1
            if marble.isMultiple(of: 23) {
                for _ in 0..<7 { circle.prepend(circle.removeLast()) }
                scores[turn % players] += marble + circle.removeFirst()
            } else {
                for _ in 0..<2 { circle.append(circle.removeFirst()) }
                circle.prepend(marble)
            }
        }
        return scores.max() ?? 0
    }
}
