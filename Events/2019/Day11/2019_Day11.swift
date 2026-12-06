import Utils

public final class AoC_2019_Day11: Puzzle {
    let program: [Int]

    public convenience init(_ input: Input) throws {
        try self.init(program: input.wholeInput.integers)
    }

    package init(program: [Int]) {
        self.program = program
    }

    public func solvePart1() -> Int { 0 }
    package func paintedHull(startingOnWhite: Bool) -> String { "" }
    public func solvePart2() -> String { "" }
}
