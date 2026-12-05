import Utils

public final class AoC_2016_Day15 {
    private struct Disc { let number, positions, initial: Int }
    private let discs: [Disc]

    public init(_ input: Input) throws {
        discs = try input.wholeInput.lines.map { line in
            let (number, positions, time, position) = try line.integers.elements()
            guard positions > 0 else { throw ParseError(line) }
            return Disc(number: number, positions: positions, initial: position - time)
        }
    }

    private func releaseTime(for discs: [Disc]) -> Int {
        chineseRemainder(discs.map { disc in
            (remainder: -disc.initial - disc.number, modulus: disc.positions)
        }) ?? 0
    }

    public func solvePart1() -> Int { releaseTime(for: discs) }
    public func solvePart2() -> Int {
        releaseTime(for: discs + [Disc(number: (discs.maxValue(of: \.number) ?? 0) + 1, positions: 11, initial: 0)])
    }
}
