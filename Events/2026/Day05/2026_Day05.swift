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
            .search(from: 0, using: .bfs())
            .sum(of: \.currentVertex)
    }

    private func nextDisplays(from display: Int) -> [Int] {
        buttons.compactMap { $0.press(on: display) }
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

    func press(on display: Int) -> Int? {
        switch self {
        case .append(let digits): return Int("\(display)\(digits)")
        case .multiply(let factor):
            let (product, overflow) = display.multipliedReportingOverflow(by: factor)
            return overflow ? nil : product
        case .divide(let divisor): return display / divisor
        case .replace(let old, let new): return Int(String(display).replacingOccurrences(of: old, with: new))
        case .octal: return Int(String(display, radix: 8))
        case .backspace: return display / 10
        }
    }
}
