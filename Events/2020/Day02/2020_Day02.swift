import RegexBuilder
import Utils

public final class AoC_2020_Day2: Puzzle {
    private let input: Input

    public init(_ input: Input) {
        self.input = input
    }

    public convenience init(_ inputFileURL: URL) {
        self.init(.contentsOfFile(inputFileURL))
    }

    public func solvePart1() async throws -> Int {
        try await countPasswords(matching: \.matchesOccurrencePolicy)
    }

    public func solvePart2() async throws -> Int {
        try await countPasswords(matching: \.matchesPositionPolicy)
    }

    private func countPasswords(matching isValid: (PasswordEntry) -> Bool) async throws -> Int {
        let position = integerCapture(matching: /[+-]?\d+/)
        let policy = Regex {
            position
            "-"
            position
            " "
            TryCapture(/\w/) { $0.first }
            #/: (.*)/#
        }
        var count = 0
        for try await line in input.lines {
            let entry = try policy.parse(line, as: "password policy", using: dropFirst(PasswordEntry.init))
            if isValid(entry) { count += 1 }
        }
        return count
    }
}

private struct PasswordEntry {
    let first, second: Int
    let letter: Character
    let password: Substring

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
