import Foundation
import Graphs
import RegexBuilder
import Utils

public final class AoC_2026_Day5: Puzzle {
    private let buttons: Set<Button>

    public init(_ input: Input) throws {
        buttons = try Button.parse(input.wholeInput.split(whereSeparator: \.isWhitespace))
    }

    public func solvePart1() -> Int {
        LazyIncidenceGraph(neighbors: nextDisplays)
            .reachableVertices(from: 0, using: .depthLimitedDFS(maxDepth: 3))
            .sum()
    }

    public func solvePart2() -> Int {
        LazyIncidenceGraph(neighbors: nextDisplays)
            .filterVertices { $0 < 10_000 }
            .reachableVertices(from: 0)
            .sum()
    }

    private func nextDisplays(from display: Int) -> [Int] {
        buttons.compactMap(display.valueAfterPressing)
    }
}

private enum Button: Hashable {
    case append(String)
    case multiply(Int)
    case divide(Int)
    case replace(old: String, new: String)
    case octal
    case backspace

    static func parse(_ labels: [Substring]) throws -> Set<Self> {
        let digits = /[0-9]+/
        let buttonLabel = Regex {
            "["
            ChoiceOf {
                Capture("oct") { _ in Self.octal }
                Capture("bksp") { _ in Self.backspace }
                Regex {
                    "*"
                    TryCapture(digits) { Int($0).map(Self.multiply) }
                }
                Regex {
                    "/"
                    TryCapture(digits) { digits -> Self? in
                        guard let divisor = Int(digits), divisor > 0 else { return nil }
                        return .divide(divisor)
                    }
                }
                TryCapture(/[0-9]+->[0-9]+/) { replacement -> Self in
                    let (old, new) = try replacement.split("->").elements()
                    return .replace(old: old, new: new)
                }
                Capture(digits) { Self.append(String($0)) }
            }
            "]"
        }

        return try Set(labels.map { label in
            guard let button = label.wholeMatch(of: buttonLabel)?.firstCapture(of: Self.self) else {
                throw ParseError("Invalid microwave button: \(label)")
            }
            return button
        })
    }
}

private extension Int {
    func valueAfterPressing(button: Button) -> Int? {
        switch button {
            case let .append(digits): return Int("\(self)\(digits)")
            case let .multiply(factor):
                let (product, overflow) = multipliedReportingOverflow(by: factor)
                return overflow ? nil : product
            case let .divide(divisor): return self / divisor
            case let .replace(old, new): return Int(String(self).replacingOccurrences(of: old, with: new))
            case .octal: return Int(String(self, radix: 8))
            case .backspace: return self / 10
        }
    }
}
