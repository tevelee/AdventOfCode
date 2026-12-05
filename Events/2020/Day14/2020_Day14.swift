import Utils

public final class AoC_2020_Day14 {
    private struct Mask {
        var ones = 0, zeros = 0, floating = 0

        init(_ text: Substring) throws {
            guard text.count == 36 else { throw ParseError(String(text)) }
            for (shift, bit) in text.reversed().enumerated() {
                switch bit {
                case "1": ones |= 1 << shift
                case "0": zeros |= 1 << shift
                case "X": floating |= 1 << shift
                default: throw ParseError(String(text))
                }
            }
        }

        func maskValue(_ value: Int) -> Int { (value | ones) & ~zeros }

        func addresses(at address: Int) -> AddressRegion {
            AddressRegion(fixed: (address | ones) & ~floating, floating: floating)
        }
    }

    private struct AddressRegion: Hashable {
        let fixed: Int
        let floating: Int
        var count: Int { 1 << floating.nonzeroBitCount }

        func intersection(_ other: Self) -> Self? {
            let conflicting = (fixed ^ other.fixed) & ~(floating | other.floating)
            guard conflicting == 0 else { return nil }
            return Self(fixed: fixed | other.fixed, floating: floating & other.floating)
        }
    }

    private let input: Input

    public init(_ input: Input) { self.input = input }

    private func forEachWrite(_ write: (Mask, Int, Int) -> Void) async throws {
        var mask: Mask?
        for try await line in input.lines {
            let (target, operand) = try line.split(separator: " = ").elements()
            if target == "mask" {
                mask = try Mask(operand)
            } else {
                guard let mask, let match = target.wholeMatch(of: /mem\[(\d+)\]/),
                      let address = Int(match.1), let value = Int(operand) else { throw ParseError(line) }
                write(mask, address, value)
            }
        }
    }

    public func solvePart1() async throws -> Int {
        var memory: [Int: Int] = [:]
        try await forEachWrite { mask, address, value in memory[address] = mask.maskValue(value) }
        return memory.values.sum()
    }

    public func solvePart2() async throws -> Int {
        var writes: [(AddressRegion, Int)] = []
        try await forEachWrite { mask, address, value in writes.append((mask.addresses(at: address), value)) }

        // Reading backwards, a write contributes only addresses that later writes did not cover.
        var covered: [AddressRegion: Int] = [:]
        var total = 0
        for (region, value) in writes.reversed() {
            var uncovered = region.count
            var additions = [region: 1]
            for (later, sign) in covered {
                guard let overlap = region.intersection(later) else { continue }
                uncovered -= sign * overlap.count
                additions[overlap, default: 0] -= sign
            }
            total += uncovered * value
            for (region, sign) in additions {
                covered[region, default: 0] += sign
                if covered[region] == 0 { covered[region] = nil }
            }
        }
        return total
    }
}
