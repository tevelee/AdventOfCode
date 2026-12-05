import Utils

public final class AoC_2020_Day15 {
    private let startingNumbers: [Int]

    public init(_ input: Input) throws {
        startingNumbers = try input.wholeInput.integers
        guard !startingNumbers.isEmpty, startingNumbers.allSatisfy({ $0 >= 0 }) else { throw ParseError() }
    }

    private func numberSpoken(on turn: Int) -> Int {
        guard turn > 0 else { return 0 }
        if turn <= startingNumbers.count { return startingNumbers[turn - 1] }

        // Every newly spoken age is smaller than the current turn.
        var lastTurn = [Int32](repeating: 0, count: turn)
        var largeStarters: [Int: Int] = [:]
        for (index, number) in startingNumbers.dropLast().enumerated() {
            if number < turn { lastTurn[number] = Int32(index + 1) }
            else { largeStarters[number] = index + 1 }
        }
        let last = startingNumbers.last!
        let previous = last < turn ? Int(lastTurn[last]) : largeStarters[last, default: 0]
        if last < turn { lastTurn[last] = Int32(startingNumbers.count) }
        var spoken = previous == 0 ? 0 : startingNumbers.count - previous
        for currentTurn in (startingNumbers.count + 1)..<turn {
            let previous = Int(lastTurn[spoken])
            lastTurn[spoken] = Int32(currentTurn)
            spoken = previous == 0 ? 0 : currentTurn - previous
        }
        return spoken
    }

    public func solvePart1(turn: Int) -> Int { numberSpoken(on: turn) }
    public func solvePart2() -> Int { numberSpoken(on: 30_000_000) }
}
