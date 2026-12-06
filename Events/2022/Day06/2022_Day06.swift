import Algorithms

public final class AoC_2022_Day6: Puzzle {
    private let signal: String

    public init(_ input: Input) throws {
        signal = try input.wholeInput
    }

    public func solvePart1() -> Int {
        findFirstDistinctCharacterWindow(in: signal, size: 4)
    }

    public func solvePart2() -> Int {
        findFirstDistinctCharacterWindow(in: signal, size: 14)
    }

    private func findFirstDistinctCharacterWindow(in string: String, size: Int) -> Int {
        string
            .windows(ofCount: size)
            .first { characters in
                Set(characters).count == size
            }?
            .endIndex
            .utf16Offset(in: string) ?? 0
    }
}
