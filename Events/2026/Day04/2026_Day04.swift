import Utils

public final class AoC_2026_Day4: Puzzle {
    private typealias Barcode = [Color?]
    private let barcodes: [Barcode]

    private enum Color: Character {
        case red = "r", orange = "o", yellow = "y", green = "g", blue = "b", violet = "v"
    }

    public init(_ input: Input) throws {
        barcodes = try input.wholeInput.lines.map { $0.map(Color.init) }
    }

    public func solvePart1() -> Int {
        barcodes.sum(of: shortestInstructionLength)
    }

    public func solvePart2() -> Int {
        shortestInstructionLength(for: Array(barcodes.joined()))
    }

    private func shortestInstructionLength(for barcode: Barcode) -> Int {
        guard !barcode.isEmpty else { return 0 }
        return (1..<barcode.count).first { length in
            matches(instructionLength: length, barcode: barcode)
        } ?? barcode.count
    }

    private func matches(instructionLength: Int, barcode: Barcode) -> Bool {
        (0..<instructionLength).allSatisfy { offset in
            stride(from: offset, to: barcode.count, by: instructionLength)
                .lazy.compactMap { barcode[$0] }
                .areSame()
        }
    }
}

private extension Sequence where Element: Equatable {
    func areSame() -> Bool {
        adjacentPairs().allSatisfy(==)
    }
}
