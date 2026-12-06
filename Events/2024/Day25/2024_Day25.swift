import Utils

public final class AoC_2024_Day25: Puzzle {
    private static let columns = 0..<5

    let keys: [[Int]]
    let locks: [[Int]]

    public init(_ input: Input) throws {
        let blocks = try input.wholeInput.paragraphs
        var keys: [[Int]] = []
        var locks: [[Int]] = []
        for block in blocks {
            let isKey = block.first == "....."
            let rows = block.map(Array.init)
            let heights = Self.columns.map { column in rows.count { $0[column] == "#" } - 1 }
            if isKey {
                keys.append(heights)
            } else {
                locks.append(heights)
            }
        }
        self.keys = keys
        self.locks = locks
    }

    public func solve() -> Int {
        locks.sum { lock in
            keys.count { key in
                Self.columns.allSatisfy { column in lock[column] + key[column] <= 5 }
            }
        }
    }
}
