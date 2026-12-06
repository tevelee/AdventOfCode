public final class AoC_2020_Day9: Puzzle {
    private let numbers: [Int]

    public init(_ input: Input) throws {
        numbers = try input.wholeInput.integers
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    package func isValidNext(_ number: Int, preambleLength: Int) -> Bool { false }
    public func solvePart1(preambleLength: Int) -> Int { 0 }
    public func solvePart2(preambleLength: Int) -> Int { 0 }
}
