import Utils

public final class AoC_2016_Day3 {
    private let input: Input
    public init(_ input: Input) { self.input = input }

    private static func valid(_ sides: [Int]) -> Bool {
        let sorted = sides.sorted()
        return sorted.count == 3 && sorted[0] + sorted[1] > sorted[2]
    }

    public func solvePart1() async throws -> Int { try await input.lines.count { Self.valid($0.integers) } }

    public func solvePart2() async throws -> Int {
        var rows: [[Int]] = [], triangles = 0
        for try await line in input.lines {
            let sides = line.integers
            guard sides.count == 3 else { throw ParseError(line) }
            rows.append(sides)
            if rows.count == 3 {
                triangles += sides.indices.count { column in Self.valid(rows.map { $0[column] }) }
                rows.removeAll(keepingCapacity: true)
            }
        }
        return triangles
    }
}
