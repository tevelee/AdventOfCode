import Utils

public final class AoC_2019_Day25 {
    let program: [Int]

    public convenience init(_ input: Input) throws {
        try self.init(program: input.wholeInput.integers)
    }

    init(program: [Int]) {
        self.program = program
    }

    func transcript(after commands: [String]) -> String { "" }
    public func solvePart1() -> Int { 0 }
}
