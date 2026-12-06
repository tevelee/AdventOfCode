import Algorithms

public final class AoC_2022_Day6: Puzzle {
    private let signal: String

    public init(_ input: Input) throws {
        signal = try input.wholeInput
    }

    public func solvePart1() -> Int {
        endOfFirstMarker(length: 4)
    }

    public func solvePart2() -> Int {
        endOfFirstMarker(length: 14)
    }

    private func endOfFirstMarker(length: Int) -> Int {
        signal.windows(ofCount: length)
            .first { Set($0).count == length }?
            .endIndex.utf16Offset(in: signal) ?? 0
    }
}
