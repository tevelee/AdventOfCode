import Utils

public final class AoC_2023_Day12: Puzzle {
    private let records: AnyAsyncSequence<SpringRecord>

    public init(_ input: Input) {
        records = input.lines.map { line in
            let (springs, groups) = try line.words.elements()
            return SpringRecord(springs: Array(springs), damagedGroups: groups.integers)
        }
        .eraseToAnyAsyncSequence()
    }

    public func solvePart1() async throws -> Int {
        try await records.sum(of: \.arrangements)
    }

    public func solvePart2() async throws -> Int {
        try await records.sum(of: \.unfolded.arrangements)
    }
}

private struct SpringRecord {
    let springs: [Character]
    let damagedGroups: [Int]

    var unfolded: Self {
        Self(
            springs: Array(Array(repeating: springs, count: 5).joined(separator: ["?"])),
            damagedGroups: Array(Array(repeating: damagedGroups, count: 5).joined())
        )
    }

    var arrangements: Int {
        let lastDamagedSpring = springs.lastIndex(of: "#")
        var spaceForGroup = Array(repeating: 0, count: springs.count + 1)
        for spring in springs.indices.reversed() where springs[spring] != "." {
            spaceForGroup[spring] = 1 + spaceForGroup[spring + 1]
        }

        // A suffix is determined by the next spring and the next damaged group.
        var cache = Array(repeating: Array<Int?>(repeating: nil, count: springs.count), count: damagedGroups.count)
        func count(from spring: Int, nextGroup: Int) -> Int {
            guard nextGroup < damagedGroups.count else {
                return spring > (lastDamagedSpring ?? -1) ? 1 : 0
            }
            guard spring < springs.count else { return 0 }
            if let cached = cache[nextGroup][spring] { return cached }

            var arrangements = springs[spring] == "#" ? 0 : count(from: spring + 1, nextGroup: nextGroup)
            let length = damagedGroups[nextGroup]
            let separator = spring + length
            let groupFits = spaceForGroup[spring] >= length && (separator == springs.count || springs[separator] != "#")
            if groupFits {
                arrangements += count(from: separator + 1, nextGroup: nextGroup + 1)
            }
            cache[nextGroup][spring] = arrangements
            return arrangements
        }

        return count(from: 0, nextGroup: 0)
    }
}
