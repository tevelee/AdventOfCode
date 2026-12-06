private import Algorithms
import Utils

public final class AoC_2023_Day5: Puzzle {
    private let seeds: [Int]
    private let maps: [AlmanacMap]

    public init(_ input: Input) throws {
        guard let (seeds, maps) = try input.wholeInput.paragraphs.headAndTail else {
            throw ParseError()
        }
        self.seeds = seeds.joined().integers
        self.maps = try maps.map { try AlmanacMap(lines: $0.dropFirst()) }
    }

    public func solvePart1() -> Int {
        seeds.minValue { seed in
            maps.reduce(seed) { $1.destination(for: $0) }
        } ?? 0
    }

    public func solvePart2() -> Int {
        let seedRanges = seeds.chunks(ofCount: 2).map { pair in
            let start = pair.first!
            let length = pair.last!
            return start ..< (start + length)
        }
        let locations = maps.reduce(seedRanges) { $1.destinations(for: $0) }
        return locations.minValue(of: \.lowerBound) ?? 0
    }
}

private struct AlmanacMap {
    struct Rule {
        let source: Range<Int>
        private let offset: Int

        init(_ line: String) throws {
            let fields = line.split(whereSeparator: \.isWhitespace)
            guard fields.count == 3, let destination = Int(fields[0]), let start = Int(fields[1]),
                  let length = Int(fields[2]), length >= 0 else { throw ParseError() }
            source = start ..< (start + length)
            offset = destination - start
        }

        func translate(_ number: Int) -> Int { number + offset }

        func translate(_ range: Range<Int>) -> Range<Int> {
            translate(range.lowerBound) ..< translate(range.upperBound)
        }
    }

    let rules: [Rule]

    init(lines: some Sequence<String>) throws {
        rules = try lines.map(Rule.init).sorted(by: \.source.lowerBound)
    }

    func destination(for number: Int) -> Int {
        rules.first { $0.source.contains(number) }?.translate(number) ?? number
    }

    func destinations(for ranges: [Range<Int>]) -> [Range<Int>] {
        ranges.reduce(into: []) { destinations, seeds in
            var remaining = seeds
            for rule in rules {
                if remaining.upperBound <= rule.source.lowerBound { break }
                let match = remaining.clamped(to: rule.source)
                guard !match.isEmpty else { continue }
                if remaining.lowerBound < match.lowerBound {
                    destinations.append(remaining.lowerBound ..< match.lowerBound)
                }
                destinations.append(rule.translate(match))
                remaining = match.upperBound ..< remaining.upperBound
                if remaining.isEmpty { break }
            }
            if !remaining.isEmpty { destinations.append(remaining) }
        }
    }
}
