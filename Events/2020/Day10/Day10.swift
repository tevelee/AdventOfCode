public final class AoC_2020_Day10 {
    private let joltageRatings: [Int]

    public init(_ input: Input) throws {
        joltageRatings = try input.wholeInput.integers
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public func solvePart1() -> Int { 0 }
    public func solvePart2() -> Int { 0 }
}
