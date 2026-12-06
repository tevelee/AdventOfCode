import Foundation
import Graphs
import Utils

public final class AoC_2026_Day5: Puzzle {
    private let buttons: Set<Button>

    public init(_ input: Input) throws {
        buttons = try Set(input.wholeInput.split(whereSeparator: \.isWhitespace).map(Button.init))
    }

    public func solvePart1() -> Int {
        iterate(from: Set([0]), times: 3) { displays in
            displays.union(displays.flatMap(nextDisplays))
        }.sum()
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

    init(_ label: Substring) throws {
        switch label {
        case "[oct]": self = .octal
        case "[bksp]": self = .backspace
        default:
            if let match = label.wholeMatch(of: /\[([0-9]+)\]/) {
                self = .append(String(match.1))
            } else if let match = label.wholeMatch(of: /\[\*([0-9]+)\]/), let factor = Int(match.1) {
                self = .multiply(factor)
            } else if let match = label.wholeMatch(of: /\[\/([0-9]+)\]/), let divisor = Int(match.1), divisor > 0 {
                self = .divide(divisor)
            } else if let match = label.wholeMatch(of: /\[([0-9]+)->([0-9]+)\]/) {
                self = .replace(old: String(match.1), new: String(match.2))
            } else {
                throw ParseError("Invalid microwave button: \(label)")
            }
        }
    }
}

private extension Int {
    func valueAfterPressing(button: Button) -> Int? {
        switch button {
        case .append(let digits): return Int("\(self)\(digits)")
        case .multiply(let factor):
            let (product, overflow) = multipliedReportingOverflow(by: factor)
            return overflow ? nil : product
        case .divide(let divisor): return self / divisor
        case .replace(let old, let new): return Int(String(self).replacingOccurrences(of: old, with: new))
        case .octal: return Int(String(self, radix: 8))
        case .backspace: return self / 10
        }
    }
}
