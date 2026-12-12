import RegexBuilder
import Utils

public final class AoC_2022_Day5: Puzzle {
    private let stacks: Stacks
    private let moves: [Move]

    public init(_ input: Input) throws {
        let (drawing, procedure) = try input.wholeInput.paragraphs.elements()
        stacks = try Stacks(drawing: drawing)
        let move = Regex {
            "move "
            integerCapture()
            " from "
            integerCapture()
            " to "
            integerCapture()
        }
        moves = try procedure.map { try move.parse($0, as: "crate move", using: dropFirst(Move.init)) }
    }

    public func solvePart1() -> String {
        stacks.applying(moves, with: .crateMover9000).topCrates
    }

    public func solvePart2() -> String {
        stacks.applying(moves, with: .crateMover9001).topCrates
    }
}

private enum Crane {
    case crateMover9000, crateMover9001
}

private struct Stacks {
    private var crates: [Int: [Character]] = [:]

    init(drawing: [String]) throws(ParseError) {
        guard let labels = drawing.last else { throw ParseError("Missing stack labels") }
        for label in labels.matches(of: /[0-9]+/) {
            guard let number = Int(label.output) else { throw ParseError("Invalid stack number") }
            let column = labels.distance(from: labels.startIndex, to: label.range.lowerBound)
            crates[number] = drawing.dropLast().reversed().compactMap { $0[relativeIndex: column] }.filter { $0 != " " }
        }
    }

    func applying(_ moves: [Move], with crane: Crane) -> Self {
        var result = self
        for move in moves where move.origin != move.destination {
            guard let lifted = result.crates[move.origin]?.suffix(move.count) else { continue }
            result.crates[move.origin]?.removeLast(move.count)
            switch crane {
                case .crateMover9000: result.crates[move.destination]?.append(contentsOf: lifted.reversed())
                case .crateMover9001: result.crates[move.destination]?.append(contentsOf: lifted)
            }
        }
        return result
    }

    var topCrates: String {
        String(crates.keys.sorted().compactMap { crates[$0]?.last })
    }
}

private struct Move {
    let count: Int
    let origin: Int
    let destination: Int
}
