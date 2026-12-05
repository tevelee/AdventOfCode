import Utils

public final class AoC_2018_Day18 {
    private let initial: [UInt8]
    private let neighbors: [[Int]]

    public init(_ input: Input) throws {
        let rows: [[UInt8]] = try input.wholeInput.lines.map { Array($0.utf8) }
        guard let width = rows.first?.count, width > 0 else { throw ParseError() }
        initial = Array(rows.joined())
        neighbors = initial.indices.map { index in
            let x = index % width, y = index / width
            return (-1...1).flatMap { dy in
                (-1...1).compactMap { dx -> Int? in
                    guard dx != 0 || dy != 0, (0..<width).contains(x + dx), rows.indices.contains(y + dy) else { return nil }
                    return (y + dy) * width + x + dx
                }
            }
        }
    }

    private func resourceValue(after minutes: Int) -> Int {
        let trees = UInt8(ascii: "|"), yard = UInt8(ascii: "#"), open = UInt8(ascii: ".")
        var acres = initial, seen: [[UInt8]: Int] = [:], minute = 0
        while minute < minutes {
            if let previous = seen[acres] {
                let period = minute - previous
                let skipped = (minutes - minute) / period * period
                if skipped > 0 { minute += skipped; continue }
            }
            seen[acres] = minute
            acres = acres.indices.map { acre in
                var woods = 0, yards = 0
                for neighbor in neighbors[acre] {
                    if acres[neighbor] == trees { woods += 1 }
                    if acres[neighbor] == yard { yards += 1 }
                }
                return switch acres[acre] {
                case open where woods >= 3: trees
                case trees where yards >= 3: yard
                case yard where woods == 0 || yards == 0: open
                default: acres[acre]
                }
            }
            minute += 1
        }
        return acres.count { $0 == trees } * acres.count { $0 == yard }
    }

    public func solvePart1() -> Int { resourceValue(after: 10) }
    public func solvePart2() -> Int { resourceValue(after: 1_000_000_000) }
}
