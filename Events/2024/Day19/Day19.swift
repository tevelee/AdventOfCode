import Utils

public final class AoC_2024_Day19 {
    private let towels: [ArraySlice<Color>: Int]
    private let lengths: [Int]
    private let designs: [[Color]]

    public init(_ input: Input) throws {
        let (patterns, designs) = try input.wholeInput.paragraphs.elements()
        let towels = patterns[0].split(separator: ", ").map { $0.compactMap(Color.init)[...] }
        self.towels = Dictionary(towels.map { ($0, 1) }, uniquingKeysWith: +)
        lengths = Set(towels.map(\.count)).filter { $0 > 0 }.sorted()
        self.designs = designs.map { $0.compactMap(Color.init) }
    }

    public func solvePart1() -> Int {
        designs.count { arrangements(of: $0, stopAfterFirst: true) > 0 }
    }

    public func solvePart2() -> Int {
        designs.sum { arrangements(of: $0, stopAfterFirst: false) }
    }

    private func arrangements(of design: [Color], stopAfterFirst: Bool) -> Int {
        var memo = Array<Int?>(repeating: nil, count: design.count + 1)
        memo[design.count] = 1

        func waysToFinish(from start: Int) -> Int {
            if let count = memo[start] { return count }

            var count = 0
            for length in lengths {
                let end = start + length
                if end > design.count { break }
                guard let matches = towels[design[start..<end]] else { continue }
                let ways = waysToFinish(from: end)
                if stopAfterFirst, ways > 0 {
                    count = 1
                    break
                }
                count += matches * ways
            }
            memo[start] = count
            return count
        }
        return waysToFinish(from: 0)
    }
}

private enum Color: Character {
    case white = "w"
    case blue = "u"
    case black = "b"
    case red = "r"
    case green = "g"
}
