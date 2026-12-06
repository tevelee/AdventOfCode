import Utils

public final class AoC_2022_Day20: Puzzle {
    private let numbers: [Int]

    public init(_ input: Input) throws {
        numbers = try input.wholeInput.lines.compactMap(Int.init)
    }

    public func solvePart1() -> Int {
        groveCoordinates(for: numbers, rounds: 1)
    }

    public func solvePart2() -> Int {
        groveCoordinates(for: numbers.map { $0 * 811_589_153 }, rounds: 10)
    }

    private func groveCoordinates(for numbers: [Int], rounds: Int) -> Int {
        guard numbers.count > 1 else { return 0 }
        var order = MixingOrder(count: numbers.count)
        for _ in 0..<rounds {
            for id in numbers.indices {
                order.move(id, by: numbers[id] % (numbers.count - 1))
            }
        }
        let mixed = order.ids.map { numbers[$0] }
        let zero = mixed.firstIndex(of: 0)!
        return [1000, 2000, 3000].sum { mixed[(zero + $0) % mixed.count] }
    }
}

// Original indices distinguish equal numbers. Moving across a chunk only costs one step.
private struct MixingOrder {
    private var chunks: [[Int]]
    private var chunkForID: [Int]
    private let chunkSize: Int

    var ids: some Sequence<Int> { chunks.joined() }

    init(count: Int) {
        let size = max(1, Int(Double(count).squareRoot()))
        chunkSize = size
        chunks = Array(0..<count).chunks(ofCount: size).map(Array.init)
        chunkForID = (0..<count).map { $0 / size }
    }

    mutating func move(_ id: Int, by distance: Int) {
        var chunk = chunkForID[id]
        let origin = chunks[chunk].firstIndex(of: id)!
        chunks[chunk].remove(at: origin)
        var offset = origin + distance
        while offset < 0 {
            chunk = (chunk - 1 + chunks.count) % chunks.count
            offset += chunks[chunk].count
        }
        while offset >= chunks[chunk].count {
            offset -= chunks[chunk].count
            chunk = (chunk + 1) % chunks.count
        }
        chunks[chunk].insert(id, at: offset)
        chunkForID[id] = chunk

        // Periodic redistribution keeps crowded chunks cheap to search and shift.
        if chunks[chunk].count > 2 * chunkSize {
            chunks = Array(chunks.joined()).chunks(ofCount: chunkSize).map(Array.init)
            for (index, entries) in chunks.enumerated() {
                for entry in entries { chunkForID[entry] = index }
            }
        }
    }
}
