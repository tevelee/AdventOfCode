import Testing
import Utils

private struct BranchAndBoundTests {
    @Test func onlyAttainableScoresPruneTheSearch() {
        let branches = ["root": ["peak", "tie", "valley"], "peak": ["summit"], "valley": ["floor"]]
        let scores = ["peak": -5, "summit": -2, "floor": -9]
        let bounds = ["root": 0, "peak": -2, "summit": -2, "tie": -2, "valley": -8, "floor": -9]
        var expanded: [String] = [], improvements: [Int] = []
        let best = maximumScore(
            from: "root", score: { scores[$0] }, upperBound: { bounds[$0]! },
            onImprovement: { _, score in improvements.append(score) }
        ) { node, visit in
            expanded.append(node)
            for child in branches[node, default: []] { visit(child) }
        }
        #expect(best == -2)
        #expect(improvements == [-5, -2])
        #expect(expanded == ["root", "peak"])
    }

    @Test func aSearchWithoutAScoringStateReturnsNil() {
        let best = maximumScore(from: 2, score: { _ in nil as Int? }, upperBound: { $0 }) { value, visit in
            if value > 0 { visit(value - 1) }
        }
        #expect(best == nil)
    }
}
