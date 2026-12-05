import Utils

public final class AoC_2018_Day3 {
    private let input: Input

    public init(_ input: Input) { self.input = input }

    private struct Claim {
        let id: Int
        let columns, rows: Range<Int>

        init(_ line: String) throws {
            let numbers = line.integers
            guard numbers.count == 5 else { throw ParseError() }
            id = numbers[0]
            columns = numbers[1]..<numbers[1] + numbers[3]
            rows = numbers[2]..<numbers[2] + numbers[4]
        }
    }

    private func fabric() async throws -> (claims: [Claim], coverage: [Int], width: Int) {
        let claims = try await input.lines.map(Claim.init).collect()
        let width = claims.maxValue(of: \.columns.upperBound) ?? 0
        let height = claims.maxValue(of: \.rows.upperBound) ?? 0
        var coverage = Array(repeating: 0, count: width * height)
        for claim in claims {
            for y in claim.rows {
                for x in claim.columns { coverage[y * width + x] += 1 }
            }
        }
        return (claims, coverage, width)
    }

    public func solvePart1() async throws -> Int { try await fabric().coverage.count { $0 > 1 } }

    public func solvePart2() async throws -> Int {
        let (claims, coverage, width) = try await fabric()
        return claims.first { claim in
            claim.rows.allSatisfy { y in claim.columns.allSatisfy { coverage[y * width + $0] == 1 } }
        }?.id ?? 0
    }
}
