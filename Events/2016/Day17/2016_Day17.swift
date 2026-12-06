import Utils

public final class AoC_2016_Day17: Puzzle {
    let passcode: String

    public init(_ input: Input) throws {
        passcode = try input.wholeInput.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    package func availableMoves(after path: String) -> Set<Character> { [] }
    public func solvePart1() -> String { "" }
    public func solvePart2() -> Int { 0 }
}
