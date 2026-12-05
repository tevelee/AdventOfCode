import Utils

public final class AoC_2020_Day19 {
    private enum Rule {
        case letter(Character)
        case alternatives([[Int]])
    }

    private struct Match: Hashable {
        let rule: Int
        let start: Int
    }

    private let rules: [Int: Rule]
    private let messages: [String]

    public init(_ input: Input) throws {
        let (definitions, messages) = try input.wholeInput.paragraphs.elements()
        self.messages = messages
        rules = try Dictionary(uniqueKeysWithValues: definitions.map { line -> (Int, Rule) in
            let (id, body) = try line.split(separator: ": ").elements()
            guard let number = Int(id) else { throw ParseError(line) }
            if body.first == "\"", let letter = body.dropFirst().first {
                return (number, .letter(letter))
            }
            return (number, .alternatives(body.split(separator: "|").map { String($0).integers }))
        })
    }

    private func matches(_ text: String, using grammar: [Int: Rule]) -> Bool {
        let letters = Array(text)
        var memo: [Match: Set<Int>] = [:]

        // Return every position at which this rule could finish, so alternatives can share prefixes.
        func ends(after rule: Int, startingAt start: Int) -> Set<Int> {
            let match = Match(rule: rule, start: start)
            if let cached = memo[match] { return cached }
            guard start < letters.count, let definition = grammar[rule] else { return [] }
            let result: Set<Int>
            switch definition {
            case let .letter(expected):
                result = letters[start] == expected ? [start + 1] : []
            case let .alternatives(branches):
                result = branches.reduce(into: []) { allEnds, branch in
                    var positions: Set<Int> = [start]
                    for child in branch {
                        positions = Set(positions.flatMap { ends(after: child, startingAt: $0) })
                        if positions.isEmpty { break }
                    }
                    allEnds.formUnion(positions)
                }
            }
            memo[match] = result
            return result
        }
        return ends(after: 0, startingAt: 0).contains(letters.count)
    }

    public func solvePart1() -> Int { messages.count { matches($0, using: rules) } }

    public func solvePart2() -> Int {
        var recursive = rules
        recursive[8] = .alternatives([[42], [42, 8]])
        recursive[11] = .alternatives([[42, 31], [42, 11, 31]])
        return messages.count { matches($0, using: recursive) }
    }
}
