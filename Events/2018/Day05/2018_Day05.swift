import Utils

public final class AoC_2018_Day5 {
    private struct Unit {
        let type: Character
        let positive: Bool

        func reacts(with other: Unit) -> Bool { type == other.type && positive != other.positive }
    }
    private let polymer: [Unit]

    public init(_ input: Input) throws {
        polymer = try input.wholeInput.filter(\.isLetter).map {
            Unit(type: Character($0.lowercased()), positive: $0.isUppercase)
        }
    }

    private func reactedLength(removing type: Character? = nil) -> Int {
        var remaining: [Unit] = []
        for unit in polymer where unit.type != type {
            if let last = remaining.last, last.reacts(with: unit) { remaining.removeLast() }
            else { remaining.append(unit) }
        }
        return remaining.count
    }

    public func solvePart1() -> Int { reactedLength() }
    public func solvePart2() -> Int { Set(polymer.map(\.type)).minValue { reactedLength(removing: $0) } ?? 0 }
}
