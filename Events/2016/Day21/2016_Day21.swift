import Utils

public final class AoC_2016_Day21 {
    private let instructions: [Operation]
    public init(_ input: Input) throws { instructions = try input.wholeInput.lines.map(Operation.init) }

    private enum Operation {
        case swapPositions(Int, Int), swapLetters(Character, Character), rotate(Int), rotateAround(Character)
        case reverse(Int, Int), move(Int, Int)

        init(_ line: String) throws {
            let words = line.split(separator: " "), values = line.integers
            switch words.prefix(2).joined(separator: " ") {
            case "swap position": self = .swapPositions(values[0], values[1])
            case "swap letter": self = .swapLetters(words[2].first!, words[5].first!)
            case "rotate left": self = .rotate(-values[0])
            case "rotate right": self = .rotate(values[0])
            case "rotate based": self = .rotateAround(words.last!.first!)
            case "reverse positions": self = .reverse(values[0], values[1])
            case "move position": self = .move(values[0], values[1])
            default: throw ParseError(line)
            }
        }

        func apply(to word: [Character]) -> [Character] {
            var result = word
            switch self {
            case let .swapPositions(a, b): result.swapAt(a, b)
            case let .swapLetters(a, b): result = word.map { $0 == a ? b : ($0 == b ? a : $0) }
            case let .rotate(steps):
                guard !word.isEmpty else { return word }
                let split = nonNegativeModulo(of: -steps, by: word.count)
                result = Array(word[split...] + word[..<split])
            case let .rotateAround(letter):
                guard let index = word.firstIndex(of: letter) else { return word }
                result = Operation.rotate(1 + index + (index >= 4 ? 1 : 0)).apply(to: word)
            case let .reverse(a, b): result[a...b].reverse()
            case let .move(a, b): let letter = result.remove(at: a); result.insert(letter, at: b)
            }
            return result
        }

        func predecessors(of word: [Character]) -> [[Character]] {
            switch self {
            case let .rotate(steps): [Operation.rotate(-steps).apply(to: word)]
            case let .move(a, b): [Operation.move(b, a).apply(to: word)]
            case .rotateAround: word.indices.map { Operation.rotate($0).apply(to: word) }.filter { apply(to: $0) == word }
            default: [apply(to: word)]
            }
        }
    }

    public func solvePart1(password: String) -> String {
        String(instructions.reduce(Array(password)) { word, operation in operation.apply(to: word) })
    }

    public func solvePart2(scrambled: String) -> String {
        let originals = instructions.reversed().reduce([Array(scrambled)]) { words, operation in
            words.flatMap(operation.predecessors)
        }
        return originals.map { String($0) }.min() ?? ""
    }
}
