import Utils

public final class AoC_2022_Day19: Puzzle {
    private let blueprints: [Blueprint]

    public init(_ input: Input) throws {
        blueprints = try input.wholeInput.lines.map(Blueprint.init)
    }

    public func solvePart1() -> Int {
        blueprints.sum { $0.id * $0.maximumGeodes(in: 24) }
    }

    public func solvePart2() -> Int {
        blueprints.prefix(3).product { $0.maximumGeodes(in: 32) }
    }
}

private struct Blueprint {
    let id: Int
    let costs: [Robot: Materials]
    let maximumSpendPerMinute: Materials

    init(_ string: String) throws {
        let regex = /Blueprint (?<id>\d+): Each ore robot costs (?<ore>\d+) ore. Each clay robot costs (?<clay>\d+) ore. Each obsidian robot costs (?<obsidianOre>\d+) ore and (?<obsidianClay>\d+) clay. Each geode robot costs (?<geodeOre>\d+) ore and (?<geodeObsidian>\d+) obsidian./
        guard let output = string.wholeMatch(of: regex)?.output,
              let id = Int(output.id), let ore = Int(output.ore), let clay = Int(output.clay),
              let obsidianOre = Int(output.obsidianOre), let obsidianClay = Int(output.obsidianClay),
              let geodeOre = Int(output.geodeOre), let geodeObsidian = Int(output.geodeObsidian) else {
            throw ParseError("Invalid robot blueprint: \(string)")
        }
        self.id = id
        costs = [
            .ore: Materials(ore: ore),
            .clay: Materials(ore: clay),
            .obsidian: Materials(ore: obsidianOre, clay: obsidianClay),
            .geode: Materials(ore: geodeOre, obsidian: geodeObsidian),
        ]
        maximumSpendPerMinute = Materials(ore: max(ore, clay, obsidianOre, geodeOre), clay: obsidianClay, obsidian: geodeObsidian)
    }

    func maximumGeodes(in minutes: Int) -> Int {
        var best = 0
        var builds: [Robot] = []
        var bestBuilds: [Robot] = []

        func explore(minutes: Int, stock: Materials, production: Materials, geodes: Int) {
            if geodes > best {
                best = geodes
                withPuzzleTrace { bestBuilds = builds }
            }
            // Even a new geode robot every minute could only add this many geodes.
            guard geodes + minutes * (minutes - 1) / 2 > best else { return }

            for robot in Robot.allCases {
                if let material = robot.material, production[keyPath: material] >= maximumSpendPerMinute[keyPath: material] { continue }
                let cost = costs[robot]!
                guard let waiting = cost.waitingTime(with: stock, production: production) else { continue }
                let elapsed = waiting + 1
                let remaining = minutes - elapsed
                guard remaining > 0 else { continue }

                var nextProduction = production
                if let material = robot.material {
                    nextProduction[keyPath: material] += 1
                }
                // A geode robot cracks one geode in every remaining minute.
                let nextGeodes = robot == .geode ? geodes + remaining : geodes
                withPuzzleTrace { builds.append(robot) }
                explore(minutes: remaining, stock: stock + production * elapsed - cost, production: nextProduction, geodes: nextGeodes)
                withPuzzleTrace { builds.removeLast() }
            }
        }

        explore(minutes: minutes, stock: Materials(), production: Materials(ore: 1), geodes: 0)
        withPuzzleTrace { print(id, best, bestBuilds.map(\.rawValue)) }
        return best
    }
}

private enum Robot: String, CaseIterable {
    case geode, obsidian, clay, ore

    var material: WritableKeyPath<Materials, Int>? {
        switch self {
        case .ore: \.ore
        case .clay: \.clay
        case .obsidian: \.obsidian
        case .geode: nil
        }
    }
}

private struct Materials {
    var ore = 0
    var clay = 0
    var obsidian = 0

    func waitingTime(with stock: Self, production: Self) -> Int? {
        func minutes(needed: Int, perMinute: Int) -> Int? {
            guard needed > 0 else { return 0 }
            guard perMinute > 0 else { return nil }
            return (needed + perMinute - 1) / perMinute
        }
        guard let ore = minutes(needed: ore - stock.ore, perMinute: production.ore),
              let clay = minutes(needed: clay - stock.clay, perMinute: production.clay),
              let obsidian = minutes(needed: obsidian - stock.obsidian, perMinute: production.obsidian) else { return nil }
        return max(ore, clay, obsidian)
    }

    static func + (lhs: Self, rhs: Self) -> Self {
        Self(ore: lhs.ore + rhs.ore, clay: lhs.clay + rhs.clay, obsidian: lhs.obsidian + rhs.obsidian)
    }

    static func - (lhs: Self, rhs: Self) -> Self {
        Self(ore: lhs.ore - rhs.ore, clay: lhs.clay - rhs.clay, obsidian: lhs.obsidian - rhs.obsidian)
    }

    static func * (lhs: Self, minutes: Int) -> Self {
        Self(ore: lhs.ore * minutes, clay: lhs.clay * minutes, obsidian: lhs.obsidian * minutes)
    }
}
