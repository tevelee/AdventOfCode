public final class AoC_2023_Day4: Puzzle {
    private let cards: [Card]

    public init(_ input: Input) throws {
        cards = try input.wholeInput.lines.compactMap(Card.init)
    }

    public func solvePart1() -> Int {
        cards.sum { card in
            pow(card.numberOfMatches, base: 2) / 2
        }
    }

    public func solvePart2() -> Int {
        var copies = Array(repeating: 1, count: cards.count)
        for (index, card) in cards.enumerated() {
            let wonCards = cards.indices.dropFirst(index + 1).prefix(card.numberOfMatches)
            for won in wonCards { copies[won] += copies[index] }
        }
        return copies.sum()
    }
}

private struct Card {
    let id: Int
    let winnerNumbers: [Int]
    let allNumbers: [Int]

    init?(rawString: String) {
        guard let values = rawString.wholeMatch(of: /Card.*?(?<id>\d+): (?<winning>.*?) \| (?<all>.*)/)?.output,
              let id = Int(values.id) else {
            return nil
        }
        self.id = id
        self.winnerNumbers = values.winning.integers
        self.allNumbers = values.all.integers
    }

    var numberOfMatches: Int {
        Set(allNumbers).intersection(Set(winnerNumbers)).count
    }
}
