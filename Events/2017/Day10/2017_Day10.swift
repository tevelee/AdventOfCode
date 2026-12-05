import Foundation
import Utils

public final class AoC_2017_Day10 {
    private let input: String

    public init(_ input: Input) throws {
        self.input = try input.wholeInput.trimmingCharacters(in: .newlines)
    }

    package func sparseHash(listSize: Int, twists: Int) -> [Int] {
        KnotHash.twist(input.integers.prefix(twists), size: listSize)
    }

    package func lengthsWithSuffix() -> [Int] { KnotHash.lengths(for: input) }
    package func denseHash(_ sparse: [Int]) -> [Int] { KnotHash.condense(sparse) }
    package func hexadecimal(_ bytes: [Int]) -> String { bytes.map { String(format: "%02x", $0) }.joined() }

    public func solvePart1(listSize: Int) -> Int {
        KnotHash.twist(input.integers, size: listSize).prefix(2).product()
    }

    public func solvePart2() -> String { hexadecimal(KnotHash.bytes(for: input)) }
}

enum KnotHash {
    static func lengths(for text: String) -> [Int] { text.utf8.map(Int.init) + [17, 31, 73, 47, 23] }

    static func twist(_ lengths: some Collection<Int>, size: Int, rounds: Int = 1) -> [Int] {
        var ring = Array(0..<size), position = 0, skip = 0
        for _ in 0..<rounds {
            for length in lengths {
                for offset in 0..<(length / 2) {
                    ring.swapAt((position + offset) % size, (position + length - 1 - offset) % size)
                }
                position = (position + length + skip) % size
                skip += 1
            }
        }
        return ring
    }

    static func condense(_ sparse: [Int]) -> [Int] {
        stride(from: 0, to: sparse.count, by: 16).map { offset in
            sparse[offset...].prefix(16).reduce(0, ^)
        }
    }

    static func bytes(for text: String) -> [Int] {
        condense(twist(lengths(for: text), size: 256, rounds: 64))
    }
}
