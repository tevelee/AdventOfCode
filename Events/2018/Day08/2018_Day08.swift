import Utils

public final class AoC_2018_Day8 {
    private struct Node {
        let children: [Node], metadata: [Int]

        init(reading values: inout ArraySlice<Int>) throws {
            guard let childCount = values.popFirst(), let metadataCount = values.popFirst(), childCount >= 0, metadataCount >= 0 else {
                throw ParseError()
            }
            children = try (0..<childCount).map { _ in try Node(reading: &values) }
            guard values.count >= metadataCount else { throw ParseError() }
            metadata = Array(values.prefix(metadataCount))
            values = values.dropFirst(metadataCount)
        }

        var sum: Int { metadata.sum() + children.sum(of: \.sum) }
        var value: Int {
            guard !children.isEmpty else { return metadata.sum() }
            let values = children.map(\.value)
            return metadata.sum { values[safe: $0 - 1] ?? 0 }
        }
    }

    private let root: Node

    public init(_ input: Input) throws {
        var values = try input.wholeInput.integers[...]
        root = try Node(reading: &values)
    }

    public func solvePart1() -> Int { root.sum }
    public func solvePart2() -> Int { root.value }
}
