import Utils

public final class AoC_2021_Day10 {
    private let lines: Lines

    public init(_ input: Input) {
        lines = input.lines.filter { !$0.isEmpty }.eraseToAnyAsyncSequence()
    }

    public convenience init(_ inputFileURL: URL) {
        self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ contents: String) {
        lines = contents.lines.async.eraseToAnyAsyncSequence()
    }

    public func solvePart1() async throws -> Int {
        try await lines.map(NavigationLine.init).sum(of: \.syntaxErrorScore)
    }

    public func solvePart2() async throws -> Int {
        let scores = try await lines
            .map(NavigationLine.init)
            .compactMap(\.completionScore)
            .collect()
            .sorted()
        return scores[scores.count / 2]
    }
}

private enum NavigationLine {
    case complete
    case corrupted(illegal: ClosingBracket)
    case incomplete(stack: [ClosingBracket])

    init(_ line: String) {
        var expectedClosings: [ClosingBracket] = []
        for character in line {
            if let expected = ClosingBracket(matching: character) {
                expectedClosings.append(expected)
            } else if let actual = ClosingBracket(rawValue: character) {
                guard expectedClosings.popLast() == actual else {
                    self = .corrupted(illegal: actual)
                    return
                }
            } else {
                break
            }
        }
        self = expectedClosings.isEmpty ? .complete : .incomplete(stack: expectedClosings)
    }

    var syntaxErrorScore: Int {
        if case .corrupted(let illegal) = self { illegal.syntaxErrorScore } else { 0 }
    }

    var completionScore: Int? {
        guard case .incomplete(let stack) = self else { return nil }
        return stack.reversed().reduce(0) { score, closing in
            score * 5 + closing.completionPoints
        }
    }
}

private enum ClosingBracket: Character {
    case parenthesis = ")", square = "]", curly = "}", angle = ">"

    init?(matching opening: Character) {
        switch opening {
        case "(": self = .parenthesis
        case "[": self = .square
        case "{": self = .curly
        case "<": self = .angle
        default: return nil
        }
    }

    var syntaxErrorScore: Int {
        switch self {
        case .parenthesis: 3
        case .square: 57
        case .curly: 1_197
        case .angle: 25_137
        }
    }

    var completionPoints: Int {
        switch self {
        case .parenthesis: 1
        case .square: 2
        case .curly: 3
        case .angle: 4
        }
    }
}
