import Graphs
import Utils

public final class AoC_2016_Day11 {
    private let pairs: [Pair]
    private let top: Int

    public init(_ input: Input) throws {
        let floors = try Array(input.wholeInput.lines)
        top = floors.count - 1
        var chips: [String: Int] = [:], generators: [String: Int] = [:]
        for (floor, description) in floors.enumerated() {
            for match in description.matches(of: /([a-z]+)-compatible microchip/) { chips[String(match.1)] = floor }
            for match in description.matches(of: /([a-z]+) generator/) { generators[String(match.1)] = floor }
        }
        guard top >= 0, chips.keys == generators.keys else { throw ParseError() }
        pairs = chips.map { Pair(chip: $0.value, generator: generators[$0.key]!) }
    }

    private struct Pair: Hashable, Comparable {
        var chip, generator: Int
        static func < (lhs: Self, rhs: Self) -> Bool { (lhs.chip, lhs.generator) < (rhs.chip, rhs.generator) }
    }

    private struct Facility: Hashable {
        let elevator: Int
        let pairs: [Pair]

        init(elevator: Int, pairs: [Pair]) {
            self.elevator = elevator
            // Element names are interchangeable once each chip is paired with its generator.
            self.pairs = pairs.sorted()
        }

        func minimumTrips(to top: Int) -> Int {
            // At a floor boundary the final ascent carries up to two items.
            // Each earlier round trip can move at most one net item upward.
            (0..<top).sum { floor in
                let below = pairs.sum { ($0.chip <= floor ? 1 : 0) + ($0.generator <= floor ? 1 : 0) }
                guard below > 0 else { return 0 }
                return elevator <= floor ? max(1, 2 * below - 3) : 2 * below
            }
        }

        func nextFloors(upTo top: Int) -> [Facility] {
            var cargo: [(pair: Int, component: WritableKeyPath<Pair, Int>)] = []
            for (index, pair) in pairs.enumerated() {
                if pair.chip == elevator { cargo.append((index, \.chip)) }
                if pair.generator == elevator { cargo.append((index, \.generator)) }
            }
            var moves: Set<Facility> = []
            for floor in [elevator + 1, elevator - 1] where (0...top).contains(floor) {
                if floor < elevator && !pairs.contains(where: { min($0.chip, $0.generator) <= floor }) { continue }
                func isSafe(_ next: [Pair]) -> Bool {
                    [floor, elevator].allSatisfy { level in
                        !next.contains { $0.generator == level } || next.allSatisfy { $0.chip != level || $0.generator == level }
                    }
                }
                for i in cargo.indices {
                    var next = pairs
                    next[cargo[i].pair][keyPath: cargo[i].component] = floor
                    if isSafe(next) { moves.insert(Facility(elevator: floor, pairs: next)) }
                    for other in cargo[(i + 1)...] {
                        next[other.pair][keyPath: other.component] = floor
                        if isSafe(next) { moves.insert(Facility(elevator: floor, pairs: next)) }
                        next[other.pair][keyPath: other.component] = elevator
                    }
                }
            }
            return Array(moves)
        }
    }

    private func steps(with pairs: [Pair]) -> Int {
        let building = LazyIncidenceGraph { [top] (state: Facility) in state.nextFloors(upTo: top) }
        let start = Facility(elevator: 0, pairs: pairs)
        let goal = Facility(elevator: top, pairs: Array(repeating: Pair(chip: top, generator: top), count: pairs.count))
        let routes = building.search(from: start, using: .aStar(
            edgeWeight: .init { _, _ in UInt(1) },
            heuristic: .init { [top] state, _ in UInt(state.minimumTrips(to: top)) }
        ))
        return routes.first { $0.currentVertex == goal }.map { Int($0.currentDistance()) } ?? 0
    }

    public func solvePart1() -> Int { steps(with: pairs) }
    public func solvePart2() -> Int { steps(with: pairs + Array(repeating: Pair(chip: 0, generator: 0), count: 2)) }
}
