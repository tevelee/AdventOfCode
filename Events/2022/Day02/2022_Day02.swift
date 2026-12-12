public final class AoC_2022_Day2: Puzzle {
    let input: Input

    public init(_ input: Input) {
        self.input = input
    }

    public func solvePart1() async throws -> Int {
        try await totalScore { opponent, symbol in
            Move(myMove: symbol)?.score(against: opponent) ?? 0
        }
    }

    public func solvePart2() async throws -> Int {
        try await totalScore { opponent, symbol in
            guard let outcome = Outcome(symbol) else { return 0 }
            return opponent.move(for: outcome).score(against: opponent)
        }
    }

    private func totalScore(_ score: (Move, Character) -> Int) async throws -> Int {
        let round = /(\w) (\w)/
        return try await input.lines.sum { line in
            guard let match = line.wholeMatch(of: round),
                  let opponent = match.1.first.flatMap(Move.init(opponentsMove:)),
                  let symbol = match.2.first else { return 0 }
            return score(opponent, symbol)
        }
    }
}

private enum Outcome {
    case win
    case draw
    case lose

    init?(_ character: Character) {
        switch character {
            case "X": self = .lose
            case "Y": self = .draw
            case "Z": self = .win
            default: return nil
        }
    }

    var score: Int {
        switch self {
            case .win: 6
            case .draw: 3
            case .lose: 0
        }
    }
}

private enum Move {
    case rock
    case paper
    case scissors

    init?(myMove move: Character) {
        switch move {
            case "X": self = .rock
            case "Y": self = .paper
            case "Z": self = .scissors
            default: return nil
        }
    }

    init?(opponentsMove move: Character) {
        switch move {
            case "A": self = .rock
            case "B": self = .paper
            case "C": self = .scissors
            default: return nil
        }
    }

    private func outcome(against move: Move) -> Outcome {
        switch (self, move) {
            case let (this, that) where this == that: .draw
            case (.rock, .scissors), (.scissors, .paper), (.paper, .rock): .win
            default: .lose
        }
    }

    private var standaloneScore: Int {
        switch self {
            case .rock: 1
            case .paper: 2
            case .scissors: 3
        }
    }

    func score(against move: Move) -> Int {
        standaloneScore + outcome(against: move).score
    }

    func move(for outcome: Outcome) -> Move {
        switch (self, outcome) {
            case let (move, .draw): move
            case (.rock, .win), (.scissors, .lose): .paper
            case (.paper, .win), (.rock, .lose): .scissors
            case (.scissors, .win), (.paper, .lose): .rock
        }
    }
}
