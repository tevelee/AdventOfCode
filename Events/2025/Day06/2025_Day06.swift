import Utils

public final class AoC_2025_Day6: Puzzle {
    private let operators: [Character]
    private let numberRows: [String]

    public init(_ input: Input) throws {
        let lines = try Array(input.wholeInput.lines)
        guard let operatorRow = lines.last else { throw ParseError() }
        operators = operatorRow.split(separator: " ").compactMap(\.first)
        numberRows = lines.dropLast()
    }

    public func solvePart1() -> Int {
        let rows = numberRows.map { $0.split(separator: " ").compactMap { Int($0) } }
        let problems = operators.indices.map { column in rows.map { $0[column] } }
        return grandTotal(of: problems)
    }

    public func solvePart2() -> Int {
        let rows = numberRows.map(Array.init)
        let digitColumns = rows[0].indices.map { column in
            rows.compactMap { $0[column].wholeNumberValue }
        }
        let problems = digitColumns.split(separator: []).map { columns in
            columns.map { Int(digits: $0) }
        }
        return grandTotal(of: problems)
    }

    private func grandTotal(of problems: [[Int]]) -> Int {
        zip(problems, operators).sum { operands, operation in
            switch operation {
                case "+": operands.sum()
                case "*": operands.product()
                default: 0
            }
        }
    }
}
