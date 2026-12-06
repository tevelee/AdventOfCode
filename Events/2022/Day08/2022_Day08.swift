import Graphs
import Utils

private typealias Tree = GridGraph.Vertex

public final class AoC_2022_Day8: Puzzle {
    private let heights: [[Int]]
    private let forest: GridGraph

    public init(_ input: Input) throws {
        heights = try input.wholeInput.lines.map { $0.compactMap(\.wholeNumberValue) }
        let width = heights.first?.count ?? 0
        guard heights.allSatisfy({ $0.count == width }) else { throw ParseError("Expected a rectangular forest") }
        forest = GridGraph(width: width, height: heights.count)
    }

    public func solvePart1() -> Int {
        var visible: Set<Tree> = []
        func look(from edge: Tree, toward direction: GridDirection) {
            var tallest = -1
            for tree in forest.ray(from: edge, toward: direction) {
                let height = heights[tree.y][tree.x]
                if height > tallest {
                    tallest = height
                    visible.insert(tree)
                }
            }
        }
        for x in 0..<forest.width {
            look(from: Tree(x: x, y: 0), toward: .down)
            look(from: Tree(x: x, y: forest.height - 1), toward: .up)
        }
        for y in 0..<forest.height {
            look(from: Tree(x: 0, y: y), toward: .right)
            look(from: Tree(x: forest.width - 1, y: y), toward: .left)
        }
        return visible.count
    }

    public func solvePart2() -> Int {
        guard forest.width > 0 else { return 0 }
        return forest.vertices().maxValue { tree in
            forest.allowedDirections.product { viewingDistance(from: tree, toward: $0) }
        } ?? 0
    }

    private func viewingDistance(from tree: Tree, toward direction: GridDirection) -> Int {
        let height = heights[tree.y][tree.x]
        var distance = 0
        for neighbor in forest.ray(from: tree, toward: direction).dropFirst() {
            distance += 1
            if heights[neighbor.y][neighbor.x] >= height { break }
        }
        return distance
    }
}
