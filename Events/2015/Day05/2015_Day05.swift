import Algorithms
import Utils

public final class AoC_2015_Day5 {
    private let input: Input
    public init(_ input: Input) { self.input = input }

    package enum Rule {
        case threeVowels, doubleLetter, repeatedPair, repeatWithGap

        func matches(_ word: String) -> Bool {
            switch self {
            case .threeVowels: word.count(where: { "aeiou".contains($0) }) >= 3
            case .doubleLetter: word.adjacentPairs().contains(where: ==)
            case .repeatWithGap: zip(word, word.dropFirst(2)).contains(where: ==)
            case .repeatedPair: hasNonoverlappingPair(in: word)
            }
        }

        private func hasNonoverlappingPair(in word: String) -> Bool {
            var firstOccurrence: [Substring: Int] = [:]
            for (offset, pair) in word.windows(ofCount: 2).enumerated() {
                if let first = firstOccurrence[pair] {
                    if offset - first >= 2 { return true }
                } else {
                    firstOccurrence[pair] = offset
                }
            }
            return false
        }
    }

    package func count(matching rule: Rule) async throws -> Int {
        try await input.lines.count(where: { rule.matches($0) })
    }

    public func solvePart1() async throws -> Int {
        try await input.lines.count { word in
            Rule.threeVowels.matches(word) && Rule.doubleLetter.matches(word)
                && !["ab", "cd", "pq", "xy"].contains(where: word.contains)
        }
    }

    public func solvePart2() async throws -> Int {
        try await input.lines.count { Rule.repeatedPair.matches($0) && Rule.repeatWithGap.matches($0) }
    }
}
