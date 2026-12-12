import RegexBuilder
import Utils

public final class AoC_2022_Day19: Puzzle {
    private let blueprints: [Blueprint]

    public init(_ input: Input) throws {
        blueprints = try Blueprint.parse(input.wholeInput.lines)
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
    let recipes: [(robot: Robot, cost: Materials)]
    let maximumSpendPerMinute: Materials

    static func parse(_ lines: some Sequence<String>) throws -> [Self] {
        let amount = integerCapture()
        let blueprint = Regex {
            "Blueprint "
            amount
            ": Each ore robot costs "
            amount
            #/ ore. Each clay robot costs /#
            amount
            #/ ore. Each obsidian robot costs /#
            amount
            " ore and "
            amount
            #/ clay. Each geode robot costs /#
            amount
            " ore and "
            amount
            #/ obsidian./#
        }
        return try lines.map { line in
            let (_, id, ore, clay, obsidianOre, obsidianClay, geodeOre, geodeObsidian) = try blueprint.parse(line, as: "robot blueprint")
            let maximumSpend = Materials(ore: max(ore, clay, obsidianOre, geodeOre), clay: obsidianClay, obsidian: geodeObsidian)
            return Blueprint(id: id, recipes: [
                (.geode, Materials(ore: geodeOre, obsidian: geodeObsidian)),
                (.obsidian, Materials(ore: obsidianOre, clay: obsidianClay)),
                (.clay, Materials(ore: clay)),
                (.ore, Materials(ore: ore)),
            ], maximumSpendPerMinute: maximumSpend)
        }
    }

    func maximumGeodes(in minutes: Int) -> Int {
        let initial = Factory(minutes: minutes, stock: Materials(), production: Materials(ore: 1), geodes: 0)
        var builds: [Robot] = [], bestBuilds: [Robot] = []
        let best = maximumScore(
            from: initial, score: \.geodes, upperBound: \.optimisticGeodes,
            onImprovement: { _, _ in withPuzzleTrace { bestBuilds = builds } }
        ) { factory, visit in
            for (robot, cost) in recipes {
                guard let next = build(robot, costing: cost, in: factory) else { continue }
                withPuzzleTrace { builds.append(robot) }
                visit(next)
                withPuzzleTrace { builds.removeLast() }
            }
        } ?? 0
        withPuzzleTrace { print(id, best, bestBuilds.map(\.rawValue)) }
        return best
    }

    private func build(_ robot: Robot, costing cost: Materials, in factory: Factory) -> Factory? {
        let material = robot.material
        if let material, factory.production[keyPath: material] >= maximumSpendPerMinute[keyPath: material] { return nil }
        guard let waiting = cost.waitingTime(with: factory.stock, production: factory.production) else { return nil }
        let elapsed = waiting + 1
        let remaining = factory.minutes - elapsed
        guard remaining > 0 else { return nil }

        var production = factory.production
        if let material { production[keyPath: material] += 1 }
        return Factory(
            minutes: remaining,
            stock: factory.stock + factory.production * elapsed - cost,
            production: production,
            geodes: factory.geodes + (robot == .geode ? remaining : 0)
        )
    }
}

private struct Factory {
    let minutes: Int
    let stock, production: Materials
    /// Geodes guaranteed by the robots already built, including their remaining production.
    let geodes: Int

    var optimisticGeodes: Int {
        // At most one new geode robot can start producing each minute.
        geodes + minutes * (minutes - 1) / 2
    }
}

private enum Robot: String {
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
