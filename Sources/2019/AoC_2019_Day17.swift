import Utils

public final class AoC_2019_Day17 {
    let program: [Int]

    public convenience init(_ input: Input) throws {
        try self.init(program: input.wholeInput.integers)
    }

    init(program: [Int]) {
        self.program = program
    }

    public func solvePart1() -> Int { 0 }
    func coversScaffold(main: String, a: String, b: String, c: String) -> Bool { false }
    func movementInput(main: String, a: String, b: String, c: String, video: Bool) -> [UInt8] { [] }
    public func solvePart2() -> Int { 0 }
}
