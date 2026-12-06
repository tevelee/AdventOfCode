public final class AoC_2020_Day5: Puzzle {
    let input: Input

    public init(_ input: Input) {
        self.input = input
    }

    public convenience init(_ inputFileURL: URL) {
        self.init(.contentsOfFile(inputFileURL))
    }

    public func solvePart1() async throws -> Int {
        try await seats().map(Self.seatID).max() ?? 0
    }

    public func solvePart2() async throws -> Int {
        let occupied = try await seats().collect().map(Self.seatID).sorted()
        for (lower, upper) in occupied.adjacentPairs() where upper - lower == 2 {
            return lower + 1
        }
        return 0
    }

    private static func seatID(of seat: (row: Int, column: Int)) -> Int {
        seat.row * 8 + seat.column
    }

    public func seats() -> some AsyncSequence<(row: Int, column: Int), any Error> {
        input.lines.map { line -> (row: Int, column: Int) in
            let row = Self.partition(line.prefix(7), upperHalf: "B")
            let column = Self.partition(line.dropFirst(7), upperHalf: "R")
            return (row, column)
        }
    }

    private static func partition(_ directions: Substring, upperHalf: Character) -> Int {
        Int(digits: directions.lazy.map { $0 == upperHalf ? 1 : 0 }, radix: 2)
    }
}
