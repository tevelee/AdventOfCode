import Graphs
import Testing
import Utils

private struct GridGraphTests {
    @Test
    func raysIncludeTheOriginAndStopAtTheBoundary() {
        let grid = GridGraph(width: 6, height: 3)
        let origin = GridGraph.Vertex(x: 4, y: 2)
        #expect(Array(grid.ray(from: origin, by: (-2, -1))) == [origin, .init(x: 2, y: 1), .init(x: 0, y: 0)])
        #expect(Array(grid.ray(from: origin, toward: .down)) == [origin])
        #expect(Array(grid.ray(from: origin, by: (Int.max, 0))) == [origin])
        #expect(Array(grid.ray(from: .init(x: -1, y: 0), toward: .right)).isEmpty)
    }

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
