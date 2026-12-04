import Utils

public final class AoC_2019_Day11 {
    let program: [Int]

    public convenience init(_ input: Input) throws {
        try self.init(program: input.wholeInput.integers)
    }

    init(program: [Int]) {
        self.program = program
    }

    public func solvePart1() -> Int { 0 }
    func paintedHull(startingOnWhite: Bool) -> String { "" }
    public func solvePart2() -> String { "" }
}
