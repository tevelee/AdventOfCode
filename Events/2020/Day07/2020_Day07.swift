public final class AoC_2020_Day7: Puzzle {
    private let rules: [String]

    public init(_ input: Input) throws {
        rules = try Array(input.wholeInput.lines)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public func solvePart1() -> Int { 0 }
    public func solvePart2() -> Int { 0 }
}
