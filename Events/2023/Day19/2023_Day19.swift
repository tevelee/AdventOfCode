import Utils

public final class AoC_2023_Day19: Puzzle {
    private let workflows: [String: [Rule]]
    private let parts: [[Character: Int]]

    public init(_ input: Input) throws {
        let (flows, parts) = try input.wholeInput.paragraphs.elements()
        let workflow = /(?<name>[a-z]+)\{(?<rules>[^}]+)\}/
        let conditionalRule = /(?<category>[xmas])(?<comparison>[<>])(?<threshold>\d+):(?<destination>[a-zA-Z]+)/
        let rating = /([xmas])=(\d+)/
        func rule(_ text: Substring) throws -> Rule {
            guard let match = text.wholeMatch(of: conditionalRule) else {
                return Rule(condition: nil, decision: Decision(text))
            }
            guard let category = match.category.first, let threshold = Int(match.threshold) else { throw ParseError() }
            let condition = Condition(
                category: category, comparison: match.comparison == "<" ? .less : .greater, threshold: threshold
            )
            return Rule(condition: condition, decision: Decision(match.destination))
        }
        workflows = try Dictionary(uniqueKeysWithValues: flows.map { line in
            let fields = try workflow.parse(line, as: "workflow")
            return try (String(fields.name), fields.rules.split(separator: ",").map(rule))
        })
        self.parts = parts.map { line in
            Dictionary(uniqueKeysWithValues: line.matches(of: rating).map {
                (Character(String($0.1)), Int($0.2)!)
            })
        }
    }

    public func solvePart1() -> Int {
        parts.filter(isAccepted).sum { $0.values.sum() }
    }

    private func isAccepted(_ part: [Character: Int]) -> Bool {
        var decision = Decision.redirect("in")
        while case let .redirect(name) = decision {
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
            case let .redirect(name):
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
