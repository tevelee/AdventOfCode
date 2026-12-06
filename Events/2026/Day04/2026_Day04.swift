import Utils

public final class AoC_2026_Day4 {
    fileprivate typealias Barcode = [Color?]
    private let barcodes: [Barcode]
    
    fileprivate enum Color: Character {
        case red = "r"
        case orange = "o"
        case yellow = "y"
        case green = "g"
        case blue = "b"
        case violet = "v"
    }

    public init(_ input: Input) throws {
        barcodes = try input.wholeInput.lines.map { $0.map(Color.init) }
    }

    public func solvePart1() -> Int {
        barcodes.sum(of: longestMatch)
    }

    public func solvePart2() -> Int {
        longestMatch(in: Array(barcodes.joined()))
    }

    private func longestMatch(in barcode: Barcode) -> Int {
        (1 ... barcode.count).first { instructionLength in
            matches(instructionLength: instructionLength, barcode: barcode)
        } ?? 1
    }

    private func matches(instructionLength: Int, barcode: Barcode) -> Bool {
        (0 ..< instructionLength).allSatisfy { offset in
            stride(from: offset, to: barcode.count, by: instructionLength)
                .lazy
                .compactMap { barcode[$0] }
                .areSame()
        }
    }
}

private extension Sequence where Element: Hashable {
    func areSame() -> Bool {
        var seen: Set<Element> = []
        for element in self {
            if seen.insert(element).inserted && seen.count > 1 {
                return false
            }
        }
        return true
    }
}
