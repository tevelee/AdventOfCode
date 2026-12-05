public final class AoC_2020_Day5 {
    let input: Input

    public init(_ input: Input) {
        self.input = input
    }

    public convenience init(_ inputFileURL: URL) {
        self.init(.contentsOfFile(inputFileURL))
    }

    public func solvePart1() async throws -> Int {
        try await seats().map { $0.row * 8 + $0.column }.max() ?? 0
    }

    public func solvePart2() async throws -> Int {
        let seats = try await seats().collect().map { $0.row * 8 + $0.column }.sorted()
        for (one, two) in seats.adjacentPairs() {
            if two - one == 2 {
                return one + 1
            }
        }
        return 0
    }

    public func seats() -> some AsyncSequence<(row: Int, column: Int), any Error> {
        input.lines.filter { !$0.isEmpty }.map { line -> (row: Int, column: Int) in
            let row = Self.partition(line.prefix(7), upperHalf: "B")
            let column = Self.partition(line.dropFirst(7), upperHalf: "R")
            return (row, column)
        }
    }

    private static func partition(_ directions: Substring, upperHalf: Character) -> Int {
        directions.reduce(0) { prefix, step in
            2 * prefix + (step == upperHalf ? 1 : 0)
        }
    }
}
