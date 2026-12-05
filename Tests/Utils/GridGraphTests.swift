import Graphs
import Testing
import Utils

private struct GridGraphTests {
    @Test
    func coveringUsesTheLongestRowAndTheRequestedDirections() {
        let grid = GridGraph(covering: ["", "abc", "d"], allowedDirections: .all)
        #expect(grid.width == 3)
        #expect(grid.height == 3)
        #expect(grid.outDegree(of: .init(x: 1, y: 1)) == 8)
    }

    @Test
    func quarterTurnsAndMovementAgreeOnBothAxes() {
        let origin = GridGraph.Vertex(x: 4, y: 7)
        for heading in GridDirection.allCases {
            #expect(heading.quarterTurns.left.quarterTurns.right == heading)
            #expect(origin.moved(heading, by: 2) == origin.moved(heading).moved(heading))
        }
        #expect(origin.moved(GridDirection.upRight.quarterTurns.right) == .init(x: 5, y: 8))
    }
}
