import Utils

public final class AoC_2024_Day19: Puzzle {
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
            var visited = Array(repeating: false, count: design.count)
            func canFinish(from start: Int) -> Bool {
                if start == design.count { return true }
                if visited[start] { return false }
                visited[start] = true
                return towels.matches(in: design, from: start).contains { canFinish(from: $0.end) }
            }
            return canFinish(from: 0)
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

    func matches(in design: [Color], from start: Int) -> some Sequence<(end: Int, count: Int)> {
        sequence(state: (prefix: self, end: start)) { state -> (end: Int, count: Int)? in
            while state.end < design.count, let next = state.prefix.byNextColor[design[state.end]] {
                state.end += 1
                state.prefix = next
                if next.towelCount > 0 { return (state.end, next.towelCount) }
            }
            return nil
        }
    }
}

private struct Color: Hashable {
    private static let codes = Set("wubrg".utf8)
    private let code: UInt8

    init?(_ stripe: Character) {
        guard let code = stripe.asciiValue, Self.codes.contains(code) else { return nil }
        self.code = code
    }
}
