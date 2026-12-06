import Utils

public final class AoC_2025_Day5: Puzzle {
    private let freshIDs: RangeSet<UInt>
    private let availableIDs: [UInt]

    public init(_ input: Input) throws {
        let (ranges, ingredients) = try input.wholeInput.paragraphs.elements()
        freshIDs = RangeSet(try ranges.map { line in
            let (first, last) = try line.split(separator: "-", omittingEmptySubsequences: false).elements()
            guard let lower = UInt(first), let upper = UInt(last), lower <= upper, upper < UInt.max else {
                throw ParseError("Invalid fresh ingredient range: \(line)")
            }
            return lower..<(upper + 1)
        })
        availableIDs = ingredients.compactMap(UInt.init)
    }

    public func solvePart1() -> Int {
        availableIDs.count(where: freshIDs.contains)
    }

    public func solvePart2() -> Int {
        freshIDs.ranges.sum(of: \.count)
    }
}
