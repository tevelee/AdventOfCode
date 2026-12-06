import Utils

public final class AoC_2019_Day17: Puzzle {
    let program: [Int]

    public convenience init(_ input: Input) throws {
        try self.init(program: input.wholeInput.integers)
    }

    package init(program: [Int]) {
        self.program = program
    }

    public func solvePart1() -> Int { 0 }
    package func coversScaffold(main: String, a: String, b: String, c: String) -> Bool { false }
    package func movementInput(main: String, a: String, b: String, c: String, video: Bool) -> [UInt8] { [] }
    public func solvePart2() -> Int { 0 }
}
