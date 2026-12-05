import Utils

public final class AoC_2026_Day4 {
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
        for length in 1..<barcode.count {
            let matches = (0..<length).allSatisfy { offset in
                var instruction: Color?
                for position in stride(from: offset, to: barcode.count, by: length) {
                    guard let color = barcode[position] else { continue }
                    if let instruction, color != instruction { return false }
                    instruction = color
                }
                return true
            }
            if matches { return length }
        }
        return barcode.count
    }
}
