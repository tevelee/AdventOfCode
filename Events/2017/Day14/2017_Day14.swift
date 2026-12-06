import Utils

public final class AoC_2017_Day14: Puzzle {
    let key: String

    public init(_ input: Input) throws {
        key = try input.wholeInput.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    package func usedSquares(row: Int) -> String { "" }
    package func region(containing square: SIMD2<Int>) -> Set<SIMD2<Int>> { [] }
    public func solvePart1() -> Int { 0 }
    public func solvePart2() -> Int { 0 }
}
