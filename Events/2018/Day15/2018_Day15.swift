import Utils

public final class AoC_2018_Day15 {
    private let initial: Battle

    public init(_ input: Input) throws { initial = try Battle(map: input.wholeInput.lines.map(Array.init)) }

    package func mapAfterRounds(_ rounds: Int) -> String {
        var battle = initial
        for _ in 0..<rounds where battle.playRound() {}
        return battle.map
    }

    package func mapAfterTurn(x: Int, y: Int, hitPointsInReadingOrder: [Int]? = nil) -> String {
        var battle = initial
        if let hitPointsInReadingOrder {
            for (id, hitPoints) in zip(battle.units.indices, hitPointsInReadingOrder) { battle.units[id].health = hitPoints }
        }
        if let id = battle.occupants[y * battle.width + x] { _ = battle.takeTurn(id) }
        return battle.map
    }

    public func solvePart1() -> Int {
        var battle = initial
        return battle.outcome()
    }

    public func solvePart2() -> Int {
        for strength in 3...200 {
            var battle = initial
            battle.elfStrength = strength
            let score = battle.outcome(stoppingAfterElfLoss: true)
            if !battle.lostElf { return score }
        }
        return 0
    }
}

private struct Battle {
    struct Unit {
        let faction: Character
        var position: Int
        var health = 200
        var alive: Bool { health > 0 }
    }

    let width: Int
    let tiles: [Character]
    let neighbors: [[Int]]
    var units: [Unit]
    var occupants: [Int?]
    var elfStrength = 3
    var lostElf = false

    init(map: [[Character]]) throws {
        guard let width = map.first?.count, width > 0, map.allSatisfy({ $0.count == width }) else { throw ParseError() }
        self.width = width
        let cells = Array(map.joined())
        tiles = cells.map { $0 == "#" ? "#" : "." }
        units = cells.enumerated().compactMap { position, tile in
            tile == "E" || tile == "G" ? Unit(faction: tile, position: position) : nil
        }
        occupants = Array(repeating: nil, count: cells.count)
        for (id, unit) in units.enumerated() { occupants[unit.position] = id }
        neighbors = cells.indices.map { position in
            let x = position % width
            return [position - width, x > 0 ? position - 1 : -1,
                    x + 1 < width ? position + 1 : -1, position + width]
                .filter { cells.indices.contains($0) && cells[$0] != "#" }
        }
    }

    var map: String {
        var cells = tiles
        for unit in units where unit.alive { cells[unit.position] = unit.faction }
        return stride(from: 0, to: cells.count, by: width).map { String(cells[$0..<$0 + width]) }.joined(separator: "\n")
    }

    mutating func outcome(stoppingAfterElfLoss: Bool = false) -> Int {
        var rounds = 0
        while playRound() {
            if stoppingAfterElfLoss && lostElf { return 0 }
            rounds += 1
        }
        return rounds * units.filter(\.alive).sum(of: \.health)
    }

    mutating func playRound() -> Bool {
        let order = units.indices.filter { units[$0].alive }.sorted { units[$0].position < units[$1].position }
        var changed = false
        for id in order where units[id].alive {
            guard units.contains(where: { $0.alive && $0.faction != units[id].faction }) else { return false }
            if takeTurn(id) { changed = true }
        }
        return changed
    }

    mutating func takeTurn(_ id: Int) -> Bool {
        let unit = units[id]
        var moved = false
        if adjacentEnemy(of: unit) == nil {
            let targets = Set(units.filter { $0.alive && $0.faction != unit.faction }
                .flatMap { neighbors[$0.position] }.filter { occupants[$0] == nil })
            if let step = firstStep(from: unit.position, toward: targets) {
                occupants[unit.position] = nil
                occupants[step] = id
                units[id].position = step
                moved = true
            }
        }
        guard let target = adjacentEnemy(of: units[id]) else { return moved }
        units[target].health -= unit.faction == "E" ? elfStrength : 3
        if !units[target].alive {
            occupants[units[target].position] = nil
            if units[target].faction == "E" { lostElf = true }
        }
        return true
    }

    private func adjacentEnemy(of unit: Unit) -> Int? {
        neighbors[unit.position].compactMap { occupants[$0] }.filter { units[$0].faction != unit.faction }
            .min { (units[$0].health, units[$0].position) < (units[$1].health, units[$1].position) }
    }

    private func firstStep(from start: Int, toward targets: Set<Int>) -> Int? {
        guard !targets.isEmpty else { return nil }
        var firstStep = Array(repeating: -1, count: tiles.count)
        var frontier = [start]
        firstStep[start] = start
        while !frontier.isEmpty {
            if let target = frontier.filter(targets.contains).min() { return firstStep[target] }
            var next: [Int] = []
            for position in frontier {
                for neighbor in neighbors[position] where occupants[neighbor] == nil && firstStep[neighbor] == -1 {
                    firstStep[neighbor] = position == start ? neighbor : firstStep[position]
                    next.append(neighbor)
                }
            }
            frontier = next
        }
        return nil
    }
}
