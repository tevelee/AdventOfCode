import Utils

public final class AoC_2016_Day16 {
    private let seed: [Bool]

    public init(_ input: Input) throws {
        seed = try input.wholeInput.trimmingCharacters(in: .whitespacesAndNewlines).map { $0 == "1" }
    }

    package func expanded() -> String { String((seed + [false] + seed.reversed().map(!)).map { $0 ? "1" : "0" }) }

    private func checksum(length: Int) -> String {
        guard length > 0 else { return "" }
        var lengths = [seed.count]
        while lengths.last! < length { lengths.append(lengths.last! * 2 + 1) }

        // A dragon is A, zero, then a reversed and inverted A. In a prefix
        // entering the mirrored half, the matching suffix of A cancels out.
        func oddParity(prefix: Int, level: Int) -> Bool {
            if level == 0 { return !seed.prefix(prefix).count(where: { $0 }).isMultiple(of: 2) }
            let half = lengths[level - 1]
            if prefix <= half { return oddParity(prefix: prefix, level: level - 1) }
            let mirrored = prefix - half - 1
            return oddParity(prefix: half - mirrored, level: level - 1) != !mirrored.isMultiple(of: 2)
        }

        var block = 1, remaining = length
        while remaining.isMultiple(of: 2) { block *= 2; remaining /= 2 }
        var previous = false
        return String(stride(from: block, through: length, by: block).map { end in
            let prefix = oddParity(prefix: end, level: lengths.count - 1)
            let odd = previous != prefix
            previous = prefix
            return (block == 1 ? odd : !odd) ? "1" : "0"
        } as [Character])
    }

    public func solvePart1(diskLength: Int) -> String { checksum(length: diskLength) }
    public func solvePart2(diskLength: Int) -> String { checksum(length: diskLength) }
}
