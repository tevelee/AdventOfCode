import Utils

public final class AoC_2020_Day2 {
    private let input: Input

    public init(_ input: Input) {
        self.input = input
    }

    public convenience init(_ inputFileURL: URL) {
        self.init(.contentsOfFile(inputFileURL))
    }

    private var entries: some AsyncSequence<PasswordEntry, any Error> {
        input.lines.filter(!\.isEmpty).map(PasswordEntry.init)
    }

    public func solvePart1() async throws -> Int {
        try await entries.count(where: \.matchesOccurrencePolicy)
    }

    public func solvePart2() async throws -> Int {
        try await entries.count(where: \.matchesPositionPolicy)
    }
}

private struct PasswordEntry {
    let first, second: Int
    let letter: Character
    let password: Substring

    init(_ line: String) throws(ParseError) {
        guard let match = line.wholeMatch(of: /(?<first>[+-]?\d+)-(?<second>[+-]?\d+) (?<letter>\w): (?<password>.*)/),
              let first = Int(match.first), let second = Int(match.second), let letter = match.letter.first else {
            throw ParseError("Invalid password policy")
        }
        self.first = first
        self.second = second
        self.letter = letter
        self.password = match.password
    }

    var matchesOccurrencePolicy: Bool {
        let occurrences = password.count { $0 == letter }
        return first <= occurrences && occurrences <= second
    }

    var matchesPositionPolicy: Bool {
        func matches(at position: Int) -> Bool {
            position > 0 && password[relativeIndex: position - 1] == letter
        }
        return matches(at: first) != matches(at: second)
    }
}
