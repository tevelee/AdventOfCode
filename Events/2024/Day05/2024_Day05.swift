import Graphs
import Utils

public final class AoC_2024_Day5: Puzzle {
    private let rules: OrderingRules
    private let updates: [[Int]]

    public init(_ input: Input) throws {
        let (rawRules, rawUpdates) = try input.wholeInput.paragraphs.elements()
        rules = try OrderingRules(pairs: rawRules.map { try $0.integers.elements() })
        updates = rawUpdates.map(\.integers)
    }

    private lazy var checkedUpdates = updates.partitioned(by: rules.accepts)

    public func solvePart1() -> Int {
        checkedUpdates.trueElements.sum(of: \.middlePage)
    }

    public func solvePart2() -> Int {
        checkedUpdates.falseElements.compactMap(rules.corrected).sum(of: \.middlePage)
    }
}

private struct OrderingRules {
    let followingPages: [Int: Set<Int>]

    init(pairs: [(before: Int, after: Int)]) {
        followingPages = pairs.grouped(by: \.before).mapValues { Set($0.map(\.after)) }
    }

    func accepts(_ update: [Int]) -> Bool {
        var printed: Set<Int> = []
        for page in update {
            if let following = followingPages[page], !printed.isDisjoint(with: following) { return false }
            printed.insert(page)
        }
        return true
    }

    func corrected(_ update: [Int]) -> [Int]? {
        var graph = InlineGraph<Int, SimpleEdge<Int>>()
        // Keep unconstrained pages and break ties in the original update order.
        for page in update { graph.addVertex(page) }
        for page in update {
            guard let following = followingPages[page] else { continue }
            for successor in update where following.contains(successor) {
                graph.addEdge(from: page, to: successor)
            }
        }
        let order = graph.topologicalSort(using: .kahn())
        return order.isValid ? order.sortedVertices : nil
    }
}

private extension Array where Element == Int {
    var middlePage: Int { self[count / 2] }
}
