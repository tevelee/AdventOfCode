import Utils

public final class AoC_2020_Day23 {
    private let labels: [Int]

    public init(_ input: Input) throws {
        let text = try input.wholeInput.trimmingCharacters(in: .whitespacesAndNewlines)
        labels = text.compactMap(\.wholeNumberValue)
        guard labels.count >= 4, labels.count == text.count, Set(labels) == Set(1...labels.count) else {
            throw ParseError("Expected distinct cup labels from 1 through the number of cups")
        }
    }

    // Indexed by cup label. Picking up or inserting three cups only changes three links.
    private func circle(after moves: Int, cupCount: Int) -> [Int] {
        var clockwise = Array(1...(cupCount + 1))
        for (first, second) in zip(labels, labels.dropFirst()) { clockwise[first] = second }
        clockwise[labels.last!] = cupCount > labels.count ? labels.count + 1 : labels[0]
        if cupCount > labels.count { clockwise[cupCount] = labels[0] }

        var current = labels[0]
        for _ in 0..<moves {
            let first = clockwise[current], second = clockwise[first], third = clockwise[second]
            var destination = current == 1 ? cupCount : current - 1
            while destination == first || destination == second || destination == third {
                destination = destination == 1 ? cupCount : destination - 1
            }
            clockwise[current] = clockwise[third]
            clockwise[third] = clockwise[destination]
            clockwise[destination] = first
            current = clockwise[current]
        }
        return clockwise
    }

    public func solvePart1(moves: Int) -> String {
        let clockwise = circle(after: moves, cupCount: labels.count)
        return sequence(first: clockwise[1]) { clockwise[$0] }.prefix { $0 != 1 }.map(String.init).joined()
    }

    public func solvePart2() -> Int {
        let clockwise = circle(after: 10_000_000, cupCount: 1_000_000)
        let first = clockwise[1]
        return first * clockwise[first]
    }
}
