import Utils

public final class AoC_2016_Day14: Puzzle {
    let salt: String

    public init(_ input: Input) throws {
        salt = try input.wholeInput.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    package func hash(at index: Int, extraRounds: Int) -> String { "" }
    public func solvePart1(key: Int) -> Int { 0 }
    public func solvePart2(key: Int) -> Int { 0 }
}
