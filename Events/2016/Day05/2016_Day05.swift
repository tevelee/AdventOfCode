import Utils

public final class AoC_2016_Day5 {
    private let doorID: [UInt8]
    private var nextIndex = 0
    private var hits: [(index: Int, position: Int, character: UInt8)] = []

    public init(_ input: Input) throws {
        doorID = Array(try input.wholeInput.trimmingCharacters(in: .whitespacesAndNewlines).utf8)
    }

    package func password(through index: Int, positional: Bool) -> String {
        var letters = [UInt8](repeating: UInt8(ascii: "_"), count: 8), filled = 0
        func accept(position: Int, character: UInt8) {
            if positional {
                guard position < 8, letters[position] == UInt8(ascii: "_") else { return }
                letters[position] = character
            } else {
                guard filled < 8 else { return }
                letters[filled] = PuzzleMD5.hexDigits[position]
            }
            filled += 1
        }
        for hit in hits.prefix(while: { $0.index <= index }) { accept(position: hit.position, character: hit.character) }

        var message = doorID, digest = [UInt8](repeating: 0, count: 16)
        while filled < 8, nextIndex <= index {
            message.append(contentsOf: String(nextIndex).utf8)
            PuzzleMD5.hash(message, into: &digest)
            if digest[0] == 0, digest[1] == 0, digest[2] < 16 {
                let position = Int(digest[2])
                let character = PuzzleMD5.hexDigits[Int(digest[3] >> 4)]
                hits.append((nextIndex, position, character))
                accept(position: position, character: character)
            }
            nextIndex += 1
            message.removeLast(message.count - doorID.count)
        }
        return String(decoding: letters.prefix(positional ? 8 : filled), as: UTF8.self)
    }

    public func solvePart1() -> String { password(through: .max, positional: false) }
    public func solvePart2() -> String { password(through: .max, positional: true) }
}
