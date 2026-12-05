import Utils

public final class AoC_2016_Day5 {
    private let doorID: [UInt8]
    private var nextIndex = 0
    private var hits: [PuzzleMD5.Hit] = []

    public init(_ input: Input) throws {
        doorID = Array(try input.wholeInput.trimmingCharacters(in: .whitespacesAndNewlines).utf8)
    }

    package func password(through index: Int, positional: Bool) -> String {
        var letters = [UInt8](repeating: UInt8(ascii: "_"), count: 8), filled = 0
        func accept(_ hit: PuzzleMD5.Hit) {
            let position = Int(hit.sixth)
            if positional {
                guard position < 8, letters[position] == UInt8(ascii: "_") else { return }
                letters[position] = PuzzleMD5.hexadecimalDigit(hit.seventh)
            } else {
                guard filled < 8 else { return }
                letters[filled] = PuzzleMD5.hexadecimalDigit(hit.sixth)
            }
            filled += 1
        }
        for hit in hits.prefix(while: { $0.index <= index }) { accept(hit) }
        while filled < 8, nextIndex <= index {
            let last = min(index, nextIndex + 262_143)
            let batch = PuzzleMD5.leadingZeroHits(prefix: doorID, in: nextIndex..<last + 1)
            hits.append(contentsOf: batch)
            for hit in batch { accept(hit) }
            nextIndex = last + 1
        }
        return String(decoding: letters.prefix(positional ? 8 : filled), as: UTF8.self)
    }

    public func solvePart1() -> String { password(through: .max, positional: false) }
    public func solvePart2() -> String { password(through: .max, positional: true) }
}
