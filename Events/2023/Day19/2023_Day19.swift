import Utils

public final class AoC_2023_Day19: Puzzle {
    private let workflows: [String: [Rule]]
    private let parts: [[Character: Int]]

    public init(_ input: Input) throws {
        let (flows, parts) = try input.wholeInput.paragraphs.elements()
        workflows = try Dictionary(uniqueKeysWithValues: flows.map { line in
            guard let match = line.wholeMatch(of: /(?<name>[a-z]+)\{(?<rules>[^}]+)\}/) else { throw ParseError() }
            return (String(match.name), try match.rules.split(separator: ",").map(Rule.init))
        })
        self.parts = parts.map { line in
            Dictionary(uniqueKeysWithValues: line.matches(of: /([xmas])=(\d+)/).map {
                (Character(String($0.output.1)), Int($0.output.2)!)
            })
        }
    }

    public func solvePart1() -> Int {
        parts.filter(isAccepted).sum { $0.values.sum() }
    }

    private func isAccepted(_ part: [Character: Int]) -> Bool {
        var decision = Decision.redirect("in")
        while case .redirect(let name) = decision {
            guard let rule = workflows[name]?.first(where: { $0.condition?.matches(part) ?? true }) else { return false }
            decision = rule.decision
        }
        return decision == .accept
    }

    public func solvePart2() -> Int {
        acceptedCombinations(in: Dictionary(uniqueKeysWithValues: "xmas".map { ($0, 1..<4001) }), at: .redirect("in"))
    }

    private func acceptedCombinations(in ranges: [Character: Range<Int>], at decision: Decision) -> Int {
        switch decision {
        case .reject: return 0
        case .accept: return ranges.values.product(of: \.count)
        case .redirect(let name):
            var remaining = ranges
            var accepted = 0
            for rule in workflows[name]! {
                guard let condition = rule.condition else {
                    return accepted + acceptedCombinations(in: remaining, at: rule.decision)
                }
                let (match, rest) = condition.split(remaining[condition.category]!)
                if !match.isEmpty {
                    var matched = remaining
                    matched[condition.category] = match
                    accepted += acceptedCombinations(in: matched, at: rule.decision)
                }
                if rest.isEmpty { break }
                remaining[condition.category] = rest
            }
            return accepted
        }
    }
}

private struct Rule {
    let condition: Condition?
    let decision: Decision

    init(_ rule: Substring) throws {
        if let match = rule.wholeMatch(of: /([xmas])([<>])(\d+):([a-zA-Z]+)/) {
            guard let category = match.output.1.first, let threshold = Int(match.output.3) else { throw ParseError() }
            condition = Condition(category: category, comparison: match.output.2 == "<" ? .less : .greater, threshold: threshold)
            decision = Decision(match.output.4)
        } else {
            condition = nil
            decision = Decision(rule)
        }
    }
}

private struct Condition {
    enum Comparison { case less, greater }

    let category: Character
    let comparison: Comparison
    let threshold: Int

    func matches(_ part: [Character: Int]) -> Bool {
        guard let value = part[category] else { return false }
        return comparison == .less ? value < threshold : value > threshold
    }

    func split(_ range: Range<Int>) -> (matching: Range<Int>, remaining: Range<Int>) {
        // A threshold outside the surviving interval sends the entire interval to one side.
        let boundary = comparison == .greater && threshold < range.upperBound ? threshold + 1 : threshold
        let split = max(range.lowerBound, min(range.upperBound, boundary))
        let below = range.lowerBound..<split, above = split..<range.upperBound
        return comparison == .less ? (below, above) : (above, below)
    }
}

private enum Decision: Equatable {
    case accept, reject, redirect(String)

    init(_ destination: Substring) {
        switch destination {
        case "A": self = .accept
        case "R": self = .reject
        default: self = .redirect(String(destination))
        }
    }
}
