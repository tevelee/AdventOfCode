import AsyncAlgorithms
import Utils

public final class AoC_2021_Day1: Puzzle {
    private let lines: Lines

    public init(_ input: Input) {
        lines = input.lines
    }

    public convenience init(_ inputFileURL: URL) {
        self.init(.contentsOfFile(inputFileURL))
    }

    public convenience init(_ input: String) {
        self.init(.text(input))
    }

    private var depths: some AsyncSequence<Int, any Error> {
        lines.compactMap(Int.init)
    }

    public func solvePart1() async throws -> Int {
        try await solvePart1_functional()
    }

    public func solvePart2() async throws -> Int {
        try await solvePart2_functional()
    }

    public func solvePart1_functional() async throws -> Int {
        try await depths.adjacentPairs().count { previous, current in current > previous }
    }

    public func solvePart1_lazy() async throws -> Int {
        struct Iteration {
            var count = 0
            var previous: Int?
        }
        return try await depths
            .reduce(into: Iteration()) { result, current in
                if let previous = result.previous, current > previous {
                    result.count += 1
                }
                result.previous = current
            }
            .count
    }

    public func solvePart1_imperative() async throws -> Int {
        var previous: Int?
        var count = 0
        for try await current in depths {
            if let previous, current > previous {
                count += 1
            }
            previous = current
        }
        return count
    }

    public func solvePart2_imperative() async throws -> Int {
        let measurements = try await depths.collect()
        var increases = 0
        for index in measurements.indices.dropFirst(3) where measurements[index] > measurements[index - 3] {
            increases += 1
        }
        return increases
    }

    public func solvePart2_lazy() async throws -> Int {
        var window: [Int] = []
        var increases = 0
        for try await depth in depths {
            if window.count == 3 {
                // Consecutive windows share two depths. Only the entering and leaving depths differ.
                let leaving = window.removeFirst()
                if depth > leaving { increases += 1 }
            }
            window.append(depth)
        }
        return increases
    }

    public func solvePart2_functional() async throws -> Int {
        struct Window {
            var oldest, middle, newest: Int?
            var increases = 0

            mutating func append(_ depth: Int) {
                if let oldest, depth > oldest { increases += 1 }
                (oldest, middle, newest) = (middle, newest, depth)
            }
        }
        return try await depths.reduce(into: Window()) { $0.append($1) }.increases
    }
}
