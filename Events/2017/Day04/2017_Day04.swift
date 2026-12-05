import Utils

public final class AoC_2017_Day4 {
    private let input: Input

    public init(_ input: Input) { self.input = input }

    private func validPassphrases(identifyingWord key: (String) -> String) async throws -> Int {
        try await input.lines.sum { line in
            let words = line.words
            return Set(words.map(key)).count == words.count ? 1 : 0
        }
    }

    public func solvePart1() async throws -> Int { try await validPassphrases { $0 } }
    public func solvePart2() async throws -> Int { try await validPassphrases { String($0.sorted()) } }
}
