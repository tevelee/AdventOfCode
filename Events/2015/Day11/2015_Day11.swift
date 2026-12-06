import Utils

public final class AoC_2015_Day11: Puzzle {
    let password: String

    public init(_ input: Input) throws {
        password = try input.wholeInput.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    package var isValidPassword: Bool { false }
    package func incremented(by count: Int) -> String { "" }

    public func solvePart1() -> String { "" }
    public func solvePart2() -> String { "" }
}
