import Utils

public final class AoC_2019_Day19 {
    let program: [Int]

    public convenience init(_ input: Input) throws {
        try self.init(program: input.wholeInput.integers)
    }

    init(program: [Int]) {
        self.program = program
    }

    public func solvePart1(scanSize: Int = 50) -> Int { 0 }
    public func solvePart2(squareSize: Int = 100) -> Int { 0 }
}
