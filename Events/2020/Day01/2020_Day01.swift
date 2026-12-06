public final class AoC_2020_Day1: Puzzle {
    private let input: Input

    public init(_ input: Input) {
        self.input = input
    }

    public convenience init(_ inputFileURL: URL) {
        self.init(.contentsOfFile(inputFileURL))
    }

    public func solvePart1() async throws -> Int {
        var earlierExpenses: Set<Int> = []
        for try await expense in input.lines.compactMap(Int.init) {
            let complement = 2020 - expense
            if earlierExpenses.contains(complement) { return expense * complement }
            earlierExpenses.insert(expense)
        }
        return 0
    }

    public func solvePart2() async throws -> Int {
        var earlierExpenses: Set<Int> = []
        var pairProductsBySum: [Int: Int] = [:]
        for try await expense in input.lines.compactMap(Int.init) {
            if let product = pairProductsBySum[2020 - expense] { return expense * product }
            for other in earlierExpenses {
                pairProductsBySum[expense + other] = expense * other
            }
            earlierExpenses.insert(expense)
        }
        return 0
    }
}
