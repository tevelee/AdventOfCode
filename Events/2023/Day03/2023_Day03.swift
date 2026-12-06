import Utils

public final class AoC_2023_Day3: Puzzle {
    private let partNumbers: [Int]
    private let numbersByGear: [Position: [Int]]

    public init(_ input: Input) throws {
        let schematic: [[Character]] = try input.wholeInput.lines.map(Array.init)
        var partNumbers: [Int] = []
        var numbersByGear: [Position: [Int]] = [:]
        for (row, line) in schematic.enumerated() {
            var column = 0
            while column < line.count {
                guard line[column].isWholeNumber else {
                    column += 1
                    continue
                }
                let start = column
                var value = 0
                while column < line.count, let digit = line[column].wholeNumberValue {
                    value = 10 * value + digit
                    column += 1
                }

                // Inspect the border of the whole number so a gear touching
                // two of its digits receives that number only once.
                var hasAdjacentSymbol = false
                for y in (row - 1...row + 1).clamped(to: 0...schematic.count - 1) {
                    let columns = (start - 1..<column + 1).clamped(to: schematic[y].indices)
                    for x in columns {
                        let tile = schematic[y][x]
                        let isSymbol = tile != "." && !tile.isWholeNumber
                        guard isSymbol else { continue }
                        hasAdjacentSymbol = true
                        if tile == "*" { numbersByGear[Position(x: x, y: y), default: []].append(value) }
                    }
                }
                if hasAdjacentSymbol { partNumbers.append(value) }
            }
        }
        self.partNumbers = partNumbers
        self.numbersByGear = numbersByGear
    }

    public func solvePart1() -> Int {
        partNumbers.sum()
    }

    public func solvePart2() -> Int {
        numbersByGear.values.filter { $0.count == 2 }.sum { $0[0] * $0[1] }
    }
}

private struct Position: Hashable {
    let x, y: Int
}
