import Utils

public final class AoC_2021_Day21: Puzzle {
    private let startingTurn: Turn

    public convenience init(_ input: Input) throws {
        try self.init(input.wholeInput)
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
        let outcomes = memoize(recursive: Self.outcomes)
        var firstWins = 0, secondWins = 0
        var secondStillPlaying = 1
        for turn in 1... {
            let first = outcomes(SoloGame(player: startingTurn.active, turns: turn))
            let second = outcomes(SoloGame(player: startingTurn.waiting, turns: turn))
            // The first player can win before the second player takes this turn.
            firstWins += first.wins * secondStillPlaying
            secondWins += second.wins * first.stillPlaying
            if first.stillPlaying == 0 || second.stillPlaying == 0 { break }
            secondStillPlaying = second.stillPlaying
        }
        return max(firstWins, secondWins)
    }

    private static let quantumRolls = product3(1...3, 1...3, 1...3)
        .map { $0 + $1 + $2 }
        .frequencies()

    private struct SoloGame: Hashable {
        let player: Player
        let turns: Int
    }

    private typealias Outcomes = (wins: Int, stillPlaying: Int)

    /// Counts games won on exactly the last turn and games still playing after it.
    private static func outcomes(for game: SoloGame, using outcomes: (SoloGame) -> Outcomes) -> Outcomes {
        if game.turns == 0 { return game.player.score >= 21 ? (1, 0) : (0, 1) }
        if game.player.score >= 21 { return (0, 0) }
        return quantumRolls.reduce(into: Outcomes(0, 0)) { totals, roll in
            let (steps, multiplicity) = roll
            let next = SoloGame(player: game.player.advanced(by: steps), turns: game.turns - 1)
            let result = outcomes(next)
            totals.wins += multiplicity * result.wins
            totals.stillPlaying += multiplicity * result.stillPlaying
        }
    }

    private struct DeterministicDie {
        var rollCount = 0

        mutating func roll() -> Int {
            defer { rollCount += 1 }
            return rollCount % 100 + 1
        }
    }

    private struct Turn {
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
