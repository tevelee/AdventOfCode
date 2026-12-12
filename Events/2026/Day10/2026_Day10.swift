import Collections
import Graphs
import Utils

public final class AoC_2026_Day10: Puzzle {
    private let regions: [Region]

    public init(_ input: Input) throws {
        regions = try input.wholeInput.paragraphs.map(Region.init)
    }

    public func solvePart1() -> Int {
        regions.product(of: \.fewestInstructions)
    }

    public func solvePart2() throws -> Int {
        try regions.product { try $0.fewestBroadcasts() }
    }
}

private typealias Position = GridGraph.Vertex

private struct Region {
    private let robots: [Position]
    private let stepsToShelter: [Position: Int]

    init(_ rows: [String]) throws {
        let tiles = rows.map(Array.init)
        func tile(at position: Position) -> Character { tiles[safe: position.y]?[safe: position.x] ?? "#" }
        let paths = GridGraph(covering: tiles).filterVertices { tile(at: $0) != "#" }
        let robots = paths.vertices().filter { tile(at: $0) == "@" }
        let shelters = paths.vertices().filter { tile(at: $0) == "S" }

        let compartments = robots.map { paths.unweightedDistances(from: $0) }
        guard compartments.allSatisfy({ compartment in
            robots.count { compartment[$0] != nil } == 1 && shelters.contains { compartment[$0] != nil }
        }) else {
            throw ParseError("Every robot needs a walled-off compartment with a shelter")
        }

        self.robots = robots
        stepsToShelter = shelters.reduce(into: [:]) { steps, shelter in
            steps.merge(paths.unweightedDistances(from: shelter), uniquingKeysWith: min)
        }
    }

    var fewestInstructions: Int {
        robots.sum { stepsToShelter[$0, default: 0] }
    }

    func fewestBroadcasts() throws -> Int {
        let broadcasts = LazyIncidenceGraph { (robots: [Position]) in
            OrderedSet<GridDirection>.orthogonal.map { direction in
                robots.map { robot in
                    let next = robot.moved(direction)
                    return stepsToShelter[next] == nil ? robot : next
                }
            }
        }
        let path = broadcasts.shortestPath(
            from: robots,
            until: { $0.allSatisfy { stepsToShelter[$0] == 0 } },
            using: .aStar(weight: .uniform(1), heuristic: .init { robots, _ in robots.maxValue { stepsToShelter[$0, default: 0] } ?? 0 })
        )
        guard let path else { throw SolutionError("The robots can never all be in shelters at once") }
        return path.edges.count
    }
}
