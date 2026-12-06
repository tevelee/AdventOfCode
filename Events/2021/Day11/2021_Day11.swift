import Graphs

public final class AoC_2021_Day11: Puzzle {
    private let levels: [[Int]]
    private let cavern: GridGraph

    public convenience init(_ input: Input) throws {
        self.init(try input.wholeInput)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ contents: String) {
        levels = contents.lines.map { line in
            line.compactMap(\.wholeNumberValue)
        }
        cavern = GridGraph(width: levels.first?.count ?? 0, height: levels.count, allowedDirections: .all)
    }

    public func solvePart1() -> Int {
        iterations { $0.count == 100 }.numberOfFlashes
    }

    public func solvePart2() -> Int {
        iterations { step in
            step.count > 0 && step.levels.allSatisfy { row in row.allSatisfy { $0 == 0 } }
        }.numberOfIterations
    }

    public typealias Iteration = (count: Int, levels: [[Int]])

    public func iterations(until condition: (Iteration) -> Bool) -> (numberOfIterations: Int, numberOfFlashes: Int, levels: String) {
        var levels = levels
        var numberOfFlashes = 0
        var numberOfIterations = 0
        while !condition((numberOfIterations, levels)) {
            numberOfFlashes += advance(&levels)
            numberOfIterations += 1
        }
        return (numberOfIterations,
                numberOfFlashes,
                levels.map { $0.map(String.init).joined(separator: "") }.joined(separator: "\n"))
    }

    private func advance(_ levels: inout [[Int]]) -> Int {
        var flashes: [GridGraph.Vertex] = []
        func gainEnergy(at point: GridGraph.Vertex) {
            levels[point.y][point.x] += 1
            if levels[point.y][point.x] == 10 { flashes.append(point) }
        }

        for point in cavern.vertices() {
            gainEnergy(at: point)
        }
        var nextFlash = 0
        while nextFlash < flashes.count {
            for edge in cavern.outgoingEdges(of: flashes[nextFlash]) {
                gainEnergy(at: edge.destination)
            }
            nextFlash += 1
        }
        for point in flashes {
            levels[point.y][point.x] = 0
        }
        return flashes.count
    }
}
