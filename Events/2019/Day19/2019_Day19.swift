import Utils

public final class AoC_2019_Day19: Puzzle {
    let program: [Int]

    public convenience init(_ input: Input) throws {
        try self.init(program: input.wholeInput.integers)
    }

    package init(program: [Int]) {
        self.program = program
    }

    public func solvePart1(scanSize: Int) -> Int { 0 }
    public func solvePart2(squareSize: Int) -> Int { 0 }
}
