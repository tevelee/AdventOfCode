public final class AoC_2020_Day8: Puzzle {
    private let instructions: [String]

    public init(_ input: Input) throws {
        instructions = try Array(input.wholeInput.lines)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public func solvePart1() -> Int { 0 }
    public func solvePart2() -> Int { 0 }
}
