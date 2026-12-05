import Algorithms
import Utils

public final class AoC_2015_Day9 {
    private var distances: [String: [String: Int]] = [:]

    public init(_ input: Input) throws {
        for line in try input.wholeInput.lines {
            let words = line.split(separator: " ").map(String.init)
            guard words.count == 5, let distance = Int(words[4]) else { throw ParseError(line) }
            distances[words[0], default: [:]][words[2]] = distance
            distances[words[2], default: [:]][words[0]] = distance
        }
    }

    private func routeLength(_ route: [String]) -> Int? {
        var total = 0
        for (from, to) in route.adjacentPairs() {
            guard let length = distances[from]?[to] else { return nil }
            total += length
        }
        return total
    }

    private lazy var lengths = Array(distances.keys).permutations().lazy.compactMap(routeLength).minAndMax()
    package func distance(along route: [String]) -> Int { routeLength(route) ?? 0 }
    public func solvePart1() -> Int { lengths?.min ?? 0 }
    public func solvePart2() -> Int { lengths?.max ?? 0 }
}
