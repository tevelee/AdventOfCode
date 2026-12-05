import Utils

public final class AoC_2018_Day24 {
    private struct Group {
        let immuneSystem: Bool, health: Int, attackType: String, initiative: Int
        let weaknesses, immunities: Set<String>
        var units, attack: Int

        var power: Int { units * attack }

        func damage(to target: Group) -> Int {
            if target.immunities.contains(attackType) { return 0 }
            return power * (target.weaknesses.contains(attackType) ? 2 : 1)
        }

        init(_ line: String, immuneSystem: Bool) throws {
            let n = line.integers
            guard n.count == 4, let damageIndex = line.words.lastIndex(of: "damage"), damageIndex > 0 else { throw ParseError() }
            self.immuneSystem = immuneSystem
            units = n[0]
            health = n[1]
            attack = n[2]
            initiative = n[3]
            attackType = line.words[damageIndex - 1]
            var weak: Set<String> = [], immune: Set<String> = []
            if let opening = line.firstIndex(of: "("), let closing = line.firstIndex(of: ")") {
                for clause in line[line.index(after: opening)..<closing].components(separatedBy: "; ") {
                    let types = clause.words.dropFirst(2).map { $0.trimmingCharacters(in: .punctuationCharacters) }
                    if clause.hasPrefix("weak") { weak.formUnion(types) }
                    else { immune.formUnion(types) }
                }
            }
            weaknesses = weak
            immunities = immune
        }
    }

    private let armies: [Group]

    public init(_ input: Input) throws {
        armies = try input.wholeInput.paragraphs.flatMap { army in
            try army.dropFirst().map { try Group($0, immuneSystem: army.first == "Immune System:") }
        }
    }

    private func battle(boost: Int) -> (immuneWon: Bool, survivors: Int) {
        var groups = armies
        for i in groups.indices where groups[i].immuneSystem { groups[i].attack += boost }
        let initiativeOrder = groups.indices.sorted { groups[$0].initiative > groups[$1].initiative }
        while true {
            let living = groups.indices.filter { groups[$0].units > 0 }
            guard let first = living.first else { return (false, 0) }
            if living.allSatisfy({ groups[$0].immuneSystem == groups[first].immuneSystem }) {
                return (groups[first].immuneSystem, living.sum { groups[$0].units })
            }
            let selectionOrder = living.sorted { (groups[$0].power, groups[$0].initiative) > (groups[$1].power, groups[$1].initiative) }
            var available = Set(living), targets: [Int: Int] = [:]
            for attacker in selectionOrder {
                let group = groups[attacker]
                let enemies = available.filter { groups[$0].immuneSystem != group.immuneSystem }
                func priority(_ target: Int) -> (Int, Int, Int) {
                    (group.damage(to: groups[target]), groups[target].power, groups[target].initiative)
                }
                if let target = enemies.max(by: { priority($0) < priority($1) }), group.damage(to: groups[target]) > 0 {
                    targets[attacker] = target
                    available.remove(target)
                }
            }
            var losses = 0
            for attacker in initiativeOrder {
                guard groups[attacker].units > 0, let target = targets[attacker] else { continue }
                let damage = groups[attacker].damage(to: groups[target])
                let killed = min(groups[target].units, damage / groups[target].health)
                groups[target].units -= killed
                losses += killed
            }
            if losses == 0 { return (false, living.sum { groups[$0].units }) }
        }
    }

    public func solvePart1() -> Int { battle(boost: 0).survivors }

    public func solvePart2() -> Int {
        for boost in 0... {
            let result = battle(boost: boost)
            if result.immuneWon { return result.survivors }
        }
        return 0
    }
}
