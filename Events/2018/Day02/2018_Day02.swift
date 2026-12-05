import Utils

public final class AoC_2018_Day2 {
    private let input: Input

    public init(_ input: Input) { self.input = input }

    package func countIDs(withLetterFrequency count: Int) async throws -> Int {
        try await input.lines.sum { $0.frequencies().values.contains(count) ? 1 : 0 }
    }

    public func solvePart1() async throws -> Int {
        var doubles = 0, triples = 0
        for try await id in input.lines {
            let counts = id.frequencies().values
            if counts.contains(2) { doubles += 1 }
            if counts.contains(3) { triples += 1 }
        }
        return doubles * triples
    }

    public func solvePart2() async throws -> String {
        var previous: [[Character]] = []
        for try await id in input.lines {
            let letters = Array(id)
            for other in previous where other.count == letters.count {
                let common = zip(letters, other).compactMap { $0 == $1 ? $0 : nil }
                if common.count == letters.count - 1 { return String(common) }
            }
            previous.append(letters)
        }
        return ""
    }
}
