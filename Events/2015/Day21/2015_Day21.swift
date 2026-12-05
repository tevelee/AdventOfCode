import Algorithms
import Utils

public final class AoC_2015_Day21 {
    private let bossHP, bossDamage, bossArmor: Int
    public init(_ input: Input) throws { (bossHP, bossDamage, bossArmor) = try input.wholeInput.integers.elements() }

    package func playerWins(hitPoints: Int, damage: Int, armor: Int) -> Bool {
        let dealt = max(1, damage - bossArmor), taken = max(1, bossDamage - armor)
        return (bossHP - 1) / dealt <= (hitPoints - 1) / taken
    }

    private struct Equipment {
        let gold, damage, armor: Int
        init(_ gold: Int, _ damage: Int, _ armor: Int) {
            self.gold = gold
            self.damage = damage
            self.armor = armor
        }
        static func + (left: Self, right: Self) -> Self {
            Self(left.gold + right.gold, left.damage + right.damage, left.armor + right.armor)
        }
    }

    private var loadouts: [Equipment] {
        let weapons = [Equipment(8,4,0), Equipment(10,5,0), Equipment(25,6,0), Equipment(40,7,0), Equipment(74,8,0)]
        let armor = [Equipment(0,0,0), Equipment(13,0,1), Equipment(31,0,2), Equipment(53,0,3), Equipment(75,0,4), Equipment(102,0,5)]
        let rings = [Equipment(25,1,0), Equipment(50,2,0), Equipment(100,3,0), Equipment(20,0,1), Equipment(40,0,2), Equipment(80,0,3)]
        return weapons.flatMap { weapon in
            armor.flatMap { armor in rings.combinations(ofCount: 0...2).map { $0.reduce(weapon + armor, +) } }
        }
    }

    private func wins(_ equipment: Equipment) -> Bool { playerWins(hitPoints: 100, damage: equipment.damage, armor: equipment.armor) }
    public func solvePart1() -> Int { loadouts.filter(wins).minValue(of: \.gold) ?? 0 }
    public func solvePart2() -> Int { loadouts.filter { !wins($0) }.maxValue(of: \.gold) ?? 0 }
}
