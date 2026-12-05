import Graphs
import Utils

public final class AoC_2020_Day7 {
    private struct Contents {
        let color: String
        let count: Int
    }

    private let rules: [String: [Contents]]
    private let luggage = "shiny gold"

    public init(_ input: Input) throws {
        rules = try Dictionary(uniqueKeysWithValues: input.wholeInput.lines.map { line in
            let (bag, contents) = try line.split(separator: " bags contain ").elements()
            let children = try contents.split(separator: ", ").compactMap { clause -> Contents? in
                if clause == "no other bags." { return nil }
                guard let match = clause.wholeMatch(of: /(\d+) (.+) bags?\.?/),
                      let count = Int(match.1) else { throw ParseError(String(clause)) }
                return Contents(color: String(match.2), count: count)
            }
            return (String(bag), children)
        })
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public func solvePart1() -> Int {
        var containers: [String: [String]] = [:]
        for (outer, contents) in rules {
            for bag in contents { containers[bag.color, default: []].append(outer) }
        }
        let graph = LazyIncidenceGraph { (bag: String) in containers[bag, default: []] }
        return graph.traverse(from: luggage, using: .bfs()).vertices.count - 1
    }

    public func solvePart2() -> Int {
        var totals: [String: Int] = [:]
        func bagsInside(_ color: String) -> Int {
            if let total = totals[color] { return total }
            let total = rules[color, default: []].sum { $0.count * (1 + bagsInside($0.color)) }
            totals[color] = total
            return total
        }
        return bagsInside(luggage)
    }
}
