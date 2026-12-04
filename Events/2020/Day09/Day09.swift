
public final class AoC_2020_Day9 {
    let input: Input
    let preambleLength: Int

    public init(_ input: Input, preambleLength: Int) {
        self.input = input
        self.preambleLength = preambleLength
    }

    public convenience init(_ input: Input) {
        self.init(input, preambleLength: 25)
    }

    public convenience init(_ inputFileURL: URL) {
        self.init(.contentsOfFile(inputFileURL))
    }

    func isValidNext(_ number: Int) async throws -> Bool { false }

    public func solvePart1() async throws -> Int {
        return 0
    }

    public func solvePart2() async throws -> Int {
        return 0
    }
}
