import Utils

public final class AoC_2024_Day19 {
    private let towels: TowelPatterns
    private let designs: [[Color]]

    public init(_ input: Input) throws {
        let (patterns, designs) = try input.wholeInput.paragraphs.elements()
        self.designs = designs.map { $0.compactMap(Color.init) }
        towels = patterns[0].split(separator: ", ").reduce(into: TowelPatterns()) { towels, pattern in
            towels.insert(pattern.compactMap(Color.init))
        }
    }

    public func solvePart1() -> Int {
        designs.count { design in
            memoizedValue(for: 0) { [towels] start, canFinish in
                if start == design.count { return true }
                return towels.matches(in: design, from: start).reversed().contains { canFinish($0.end) }
            }
        }
    }

    public func solvePart2() -> Int {
        designs.sum { design in
            memoizedValue(for: 0) { [towels] start, waysToFinish in
                if start == design.count { return 1 }
                return towels.matches(in: design, from: start).sum { $0.count * waysToFinish($0.end) }
            }
        }
    }
}

private struct TowelPatterns {
    private var byNextColor: [Color: TowelPatterns] = [:]
    private var towelCount = 0

    mutating func insert(_ pattern: some Collection<Color>) {
        if let color = pattern.first {
            byNextColor[color, default: TowelPatterns()].insert(pattern.dropFirst())
        } else {
            towelCount += 1
        }
    }

    func matches(in design: [Color], from start: Int) -> [(end: Int, count: Int)] {
        var matches: [(end: Int, count: Int)] = []
        var prefix = self
        for stripe in start..<design.count {
            guard let next = prefix.byNextColor[design[stripe]] else { break }
            prefix = next
            if prefix.towelCount > 0 { matches.append((stripe + 1, prefix.towelCount)) }
        }
        return matches
    }
}

private enum Color: Character {
    case white = "w"
    case blue = "u"
    case black = "b"
    case red = "r"
    case green = "g"
}
