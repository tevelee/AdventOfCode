import Utils

public final class AoC_2016_Day6 {
    private let input: Input
    public init(_ input: Input) { self.input = input }

    private func message(preferring compare: (Int, Int) -> Bool) async throws -> String {
        var columns: [[Character: Int]] = []
        for try await line in input.lines {
            if columns.isEmpty { columns = Array(repeating: [:], count: line.count) }
            guard line.count == columns.count else { throw ParseError(line) }
            for (column, letter) in line.enumerated() { columns[column][letter, default: 0] += 1 }
        }
        return String(columns.compactMap { counts in
            counts.min { a, b in a.value == b.value ? a.key < b.key : compare(a.value, b.value) }?.key
        })
    }

    public func solvePart1() async throws -> String { try await message(preferring: >) }
    public func solvePart2() async throws -> String { try await message(preferring: <) }
}
