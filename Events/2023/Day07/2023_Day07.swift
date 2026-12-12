private import RegexBuilder

public final class AoC_2023_Day7: Puzzle {
    private let entries: [Entry]

    public init(_ input: Input) throws {
        let entry = Regex {
            #/([AKQJT2-9]{5}) /#
            integerCapture()
        }
        entries = try input.wholeInput.lines.map { line in
            let (_, cards, bid) = try entry.parse(line, as: "hand and bid")
            return Entry(hand: Hand(cards: cards.compactMap(Card.init)), bid: bid)
        }
    }

    public func solvePart1() -> Int {
        totalWinnings(for: entries)
    }

    public func solvePart2() -> Int {
        totalWinnings(for: entries.map(\.switchingJacksToJokers))
    }

    private func totalWinnings(for entries: [Entry]) -> Int {
        entries.sorted(by: \.hand).enumerated().sum { index, entry in
            (index + 1) * entry.bid
        }
    }
}

private struct Entry {
    let hand: Hand
    let bid: Int
}

private struct Hand: Comparable {
    let cards: [Card]
    let category: Category

    init(cards: [Card]) {
        self.cards = cards
        category = Category(cards: cards)
    }

    var switchingJacksToJokers: Hand {
        Hand(cards: cards.map { $0 == .jack ? .joker : $0 })
    }

    static func < (lhs: Hand, rhs: Hand) -> Bool {
        if lhs.category == rhs.category {
            lhs.cards.lexicographicallyPrecedes(rhs.cards)
        } else {
            lhs.category.rawValue < rhs.category.rawValue
        }
    }

    enum Category: Int {
        case highCard, onePair, twoPairs, threeOfAKind, fullHouse, fourOfAKind, fiveOfAKind

        init(cards: [Card]) {
            var countsByCard = cards.frequencies()
            let jokers = countsByCard.removeValue(forKey: .joker) ?? 0
            var groups = countsByCard.values.sorted(by: >)
            guard !groups.isEmpty else {
                self = .fiveOfAKind // All five cards are jokers.
                return
            }
            groups[0] += jokers
            self = switch groups {
                case [5]: .fiveOfAKind
                case [4, 1]: .fourOfAKind
                case [3, 2]: .fullHouse
                case [3, 1, 1]: .threeOfAKind
                case [2, 2, 1]: .twoPairs
                case [2, 1, 1, 1]: .onePair
                case [1, 1, 1, 1, 1]: .highCard
                default: preconditionFailure("A hand must have five cards")
            }
        }
    }
}

private enum Card: Character, Equatable {
    case ace = "A"
    case king = "K"
    case queen = "Q"
    case jack = "J"
    case number10 = "T"
    case number9 = "9"
    case number8 = "8"
    case number7 = "7"
    case number6 = "6"
    case number5 = "5"
    case number4 = "4"
    case number3 = "3"
    case number2 = "2"
    case joker = "*"
}

extension Entry {
    var switchingJacksToJokers: Entry {
        Entry(hand: hand.switchingJacksToJokers, bid: bid)
    }
}

extension Card: Comparable {
    static func < (lhs: Card, rhs: Card) -> Bool {
        lhs.value < rhs.value
    }
}

extension Card {
    private var value: Int {
        switch self {
            case .ace: 14
            case .king: 13
            case .queen: 12
            case .jack: 11
            case .number10: 10
            case .number9: 9
            case .number8: 8
            case .number7: 7
            case .number6: 6
            case .number5: 5
            case .number4: 4
            case .number3: 3
            case .number2: 2
            case .joker: 1
        }
    }
}
