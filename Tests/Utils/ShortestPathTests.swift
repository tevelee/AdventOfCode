import Graphs
import Testing
import Utils

private struct ShortestPathTests {
    @Test
    func keepsBothOptimalBranchesAndRejectsAnUnreachableNeighbor() {
        let edges = ["start": ["left", "right", "end", "dead"], "left": ["end"], "right": ["end"]]
        let routes = shortestPathGraph(
            distancesToGoal: ["start": 2, "left": 1, "right": 1, "end": 0],
            neighbors: { edges[$0, default: []] }
        ) { from, to in
            from == "start" && to == "end" ? 3 : 1
        }
        let paths = routes.allPaths(from: "start", to: "end").map(\.vertices)
        #expect(Set(paths) == [["start", "left", "end"], ["start", "right", "end"]])
        #expect(Set(routes.successors(of: "start")) == ["left", "right"])
    }
}
