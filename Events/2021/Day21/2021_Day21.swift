import Utils

public final class AoC_2021_Day21 {
    private let startingTurn: Turn

    public convenience init(_ input: Input) throws {
        self.init(try input.wholeInput)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ input: String) {
        let players = Array(input.lines).map { line in
            Player(position: Int(line.split(separator: " ").last!)!)
        }
        startingTurn = Turn(active: players[0], waiting: players[1])
    }

    public func solvePart1() -> Int {
        var turn = startingTurn
        var die = DeterministicDie()
        while turn.waiting.score < 1_000 {
            let steps = die.roll() + die.roll() + die.roll()
            turn = turn.advancing(by: steps)
        }
        return turn.active.score * die.rollCount
    }

    public func solvePart2() -> Int {
        typealias Wins = (active: Int, waiting: Int)
        var memo: [Turn: Wins] = [:]
        func wins(from turn: Turn) -> Wins {
            if turn.waiting.score >= 21 { return (0, 1) }
            if let cached = memo[turn] { return cached }

            var totals: Wins = (0, 0)
            for (steps, frequency) in Self.quantumRolls {
                let next = wins(from: turn.advancing(by: steps))
                totals.active += frequency * next.waiting
                totals.waiting += frequency * next.active
            }
            memo[turn] = totals
            return totals
        }

        let result = wins(from: startingTurn)
        return max(result.active, result.waiting)
    }

    private static let quantumRolls = product3(1...3, 1...3, 1...3)
        .map { $0 + $1 + $2 }.grouped { $0 }.mapValues(\.count)

    private struct DeterministicDie {
        var rollCount = 0

        mutating func roll() -> Int {
            defer { rollCount += 1 }
            return rollCount % 100 + 1
        }
    }

    private struct Turn: Hashable {
        let active: Player
        let waiting: Player

        func advancing(by steps: Int) -> Turn {
            Turn(active: waiting, waiting: active.advanced(by: steps))
        }
    }

    private struct Player: Hashable {
        let position: Int
        var score = 0

        func advanced(by steps: Int) -> Player {
            let landing = (position - 1 + steps) % 10 + 1
            return Player(position: landing, score: score + landing)
        }
    }
}
