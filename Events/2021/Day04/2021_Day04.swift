import Utils

public final class AoC_2021_Day4: Puzzle {
    private let draws: [Int]
    private let boards: [Board]

    public convenience init(_ input: Input) throws {
        self.init(try input.wholeInput)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ content: String) {
        let sections = content.paragraphs
        draws = sections[0][0].split(separator: ",").compactMap { Int($0) }
        boards = sections.dropFirst().map(Board.init)
    }

    public func solvePart1() -> Int {
        score(of: .first)
    }

    public func solvePart2() -> Int {
        score(of: .last)
    }

    private enum Winner { case first, last }

    private func score(of winner: Winner) -> Int {
        var boards = boards
        var lastWinningScore = 0
        for number in draws {
            for index in boards.indices {
                guard let score = boards[index].winningScore(marking: number) else { continue }
                if winner == .first { return score }
                lastWinningScore = score
            }
        }
        return lastWinningScore
    }

    private struct Board {
        private var cells: [(value: Int, marked: Bool)]
        private var hasWon = false

        init(_ rows: [String]) {
            cells = rows.flatMap { row in
                row.split(separator: " ").compactMap { Int($0) }.map { ($0, false) }
            }
        }

        mutating func winningScore(marking number: Int) -> Int? {
            guard !hasWon, let index = cells.firstIndex(where: { $0.value == number }) else { return nil }
            cells[index].marked = true

            let side = 5
            let rowStart = index / side * side
            let column = index % side
            let completeRow = (0..<side).allSatisfy { cells[rowStart + $0].marked }
            let completeColumn = (0..<side).allSatisfy { cells[$0 * side + column].marked }
            hasWon = completeRow || completeColumn
            guard hasWon else { return nil }
            return cells.lazy.filter(!\.marked).sum(of: \.value) * number
        }
    }
}
