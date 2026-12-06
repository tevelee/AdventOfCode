import Algorithms

public final class AoC_2021_Day14: Puzzle {
    private let template: String
    private let insertionRules: [ElementPair: Character]

    private struct ElementPair: Hashable {
        let left, right: Character
    }

    public convenience init(_ input: Input) throws {
        self.init(try input.wholeInput)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ contents: String) {
        let sections = contents.paragraphs
        template = sections[0][0]
        insertionRules = Dictionary(uniqueKeysWithValues: sections[1].map { line in
            let rule = line.components(separatedBy: " -> ")
            let pair = ElementPair(left: rule[0].first!, right: rule[0].last!)
            return (pair, rule[1].first!)
        })
    }

    public func solvePart1() -> Int {
        elementCountDifference(after: 10)
    }

    public func solvePart2() -> Int {
        elementCountDifference(after: 40)
    }

    private func elementCountDifference(after steps: Int) -> Int {
        var elementCounts = template.frequencies()
        var pairCounts = template.adjacentPairs().map(ElementPair.init).frequencies()

        for _ in 0..<steps {
            var nextPairCounts: [ElementPair: Int] = [:]
            for (pair, count) in pairCounts {
                guard let inserted = insertionRules[pair] else { continue }
                elementCounts[inserted, default: 0] += count
                nextPairCounts[ElementPair(left: pair.left, right: inserted), default: 0] += count
                nextPairCounts[ElementPair(left: inserted, right: pair.right), default: 0] += count
            }
            pairCounts = nextPairCounts
        }

        let counts = elementCounts.values.minAndMax()!
        return counts.max - counts.min
    }
}
