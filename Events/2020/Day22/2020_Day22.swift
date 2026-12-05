import Collections
import Utils

public final class AoC_2020_Day22 {
    private enum Player { case first, second }
    private struct Decks: Hashable {
        var first, second: Deque<Int>

        func score(for winner: Player) -> Int {
            let cards = winner == .first ? first : second
            return cards.reversed().enumerated().sum { ($0 + 1) * $1 }
        }
    }

    private let startingDecks: Decks

    public init(_ input: Input) throws {
        let (first, second) = try input.wholeInput.paragraphs.elements()
        startingDecks = Decks(first: Deque(first.dropFirst().compactMap(Int.init)),
                              second: Deque(second.dropFirst().compactMap(Int.init)))
    }

    public func solvePart1() -> Int { winningScore(recursive: false) }
    public func solvePart2() -> Int { winningScore(recursive: true) }

    private func winningScore(recursive: Bool) -> Int {
        var previousWinners: [Decks: Player] = [:]
        func play(_ decks: inout Decks) -> Player {
            var history: Set<Decks> = []
            while !decks.first.isEmpty, !decks.second.isEmpty {
                if recursive, !history.insert(decks).inserted { return .first }
                let first = decks.first.removeFirst(), second = decks.second.removeFirst()
                let winner: Player
                if recursive, first <= decks.first.count, second <= decks.second.count {
                    let subgame = Decks(first: Deque(decks.first.prefix(first)), second: Deque(decks.second.prefix(second)))
                    if let cached = previousWinners[subgame] {
                        winner = cached
                    } else {
                        var remaining = subgame
                        winner = play(&remaining)
                        previousWinners[subgame] = winner
                    }
                } else {
                    winner = first > second ? .first : .second
                }
                switch winner {
                case .first: decks.first.append(contentsOf: [first, second])
                case .second: decks.second.append(contentsOf: [second, first])
                }
            }
            return decks.first.isEmpty ? .second : .first
        }

        var decks = startingDecks
        let winner = play(&decks)
        return decks.score(for: winner)
    }
}
