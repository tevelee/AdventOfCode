import Collections
import Utils

public final class AoC_2015_Day22 {
    private let bossHP, damage: Int
    public init(_ input: Input) throws { (bossHP, damage) = try input.wholeInput.integers.elements() }

    private enum Spell: Int, CaseIterable {
        case missile = 53, drain = 73, shield = 113, poison = 173, recharge = 229
    }

    private struct Duel: Hashable {
        var hp, mana, bossHP: Int
        var shield = 0, poison = 0, recharge = 0

        mutating func applyEffects() {
            if shield > 0 { shield -= 1 }
            if poison > 0 { bossHP -= 3; poison -= 1 }
            if recharge > 0 { mana += 101; recharge -= 1 }
        }

        mutating func cast(_ spell: Spell) -> Bool {
            guard mana >= spell.rawValue else { return false }
            switch spell {
            case .missile: bossHP -= 4
            case .drain: bossHP -= 2; hp += 2
            case .shield where shield == 0: shield = 6
            case .poison where poison == 0: poison = 6
            case .recharge where recharge == 0: recharge = 5
            default: return false
            }
            mana -= spell.rawValue
            return true
        }
    }

    private struct Candidate: Comparable {
        let duel: Duel, spent: Int
        static func < (lhs: Self, rhs: Self) -> Bool { lhs.spent < rhs.spent }
        static func == (lhs: Self, rhs: Self) -> Bool { lhs.spent == rhs.spent }
    }

    private func leastMana(hitPoints: Int, mana: Int, hard: Bool) -> Int {
        let initial = Duel(hp: hitPoints, mana: mana, bossHP: bossHP)
        var frontier = Heap([Candidate(duel: initial, spent: 0)])
        var cheapest = [initial: 0]
        while let candidate = frontier.popMin() {
            var duel = candidate.duel
            guard candidate.spent == cheapest[duel] else { continue }
            if duel.bossHP <= 0 { return candidate.spent }
            if hard { duel.hp -= 1 }
            guard duel.hp > 0 else { continue }
            duel.applyEffects()
            if duel.bossHP <= 0 { return candidate.spent }
            for spell in Spell.allCases {
                var next = duel
                guard next.cast(spell) else { continue }
                next.applyEffects()
                if next.bossHP > 0 { next.hp -= max(1, damage - (next.shield > 0 ? 7 : 0)) }
                let spent = candidate.spent + spell.rawValue
                guard next.hp > 0, spent < cheapest[next, default: .max] else { continue }
                cheapest[next] = spent
                frontier.insert(Candidate(duel: next, spent: spent))
            }
        }
        return 0
    }

    public func solvePart1(hitPoints: Int, mana: Int) -> Int { leastMana(hitPoints: hitPoints, mana: mana, hard: false) }
    public func solvePart2() -> Int { leastMana(hitPoints: 50, mana: 500, hard: true) }
}
