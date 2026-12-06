import Utils

public final class AoC_2017_Day10: Puzzle {
    let lengths: String

    public init(_ input: Input) throws {
        lengths = try input.wholeInput.trimmingCharacters(in: .newlines)
    }

    package func sparseHash(listSize: Int, twists: Int) -> [Int] { [] }
    package func lengthsWithSuffix() -> [Int] { [] }
    package func denseHash(_ sparse: [Int]) -> [Int] { [] }
    package func hexadecimal(_ bytes: [Int]) -> String { "" }
    public func solvePart1(listSize: Int) -> Int { 0 }
    public func solvePart2() -> String { "" }
}
