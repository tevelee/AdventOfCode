import Graphs
import Utils

public final class AoC_2026_Day6: Puzzle {
    private let distancesFromCorners: [[Int: Int]]

    public init(_ input: Input) throws {
        var neighbors: [Int: Set<Int>] = [:]
        for line in try input.wholeInput.lines {
            let (source, destinations) = try line.split(separator: "-").elements()
            guard let light = Int(source) else { throw ParseError("Invalid light ID") }
            for destination in destinations.split(separator: ",") {
                guard let other = Int(destination) else { throw ParseError("Invalid light ID") }
                neighbors[light, default: []].insert(other)
                neighbors[other, default: []].insert(light)
            }
        }

        let corners = neighbors.filter { $0.value.count == 2 }.keys
        guard corners.count == 4 else { throw ParseError("Expected four corners") }
        let graph = LazyIncidenceGraph { (light: Int) in neighbors[light, default: []] }
        distancesFromCorners = corners.map(graph.unweightedDistances(from:))
    }

    public func solvePart1() throws -> Int {
        let center = distancesFromCorners[0].first { light, distance in
            distancesFromCorners.dropFirst().allSatisfy { $0[light] == distance }
        }
        guard let center else { throw ParseError("Expected a single central light") }
        return center.key
    }

    public func solvePart2(light: Int, references: [Int: SIMD2<Int>]) throws -> String {
        guard let (anchor, position) = references.first else { throw ParseError("Missing reference lights") }

        // For each diagonal, one corner's wire distances equal the projected coordinates
        // up to a constant. The anchor gives the offset and the other references check it.
        func diagonal(_ project: (SIMD2<Int>) -> Int) throws -> Int {
            let values = distancesFromCorners.compactMap { distances -> Int? in
                guard let fromAnchor = distances[anchor], let toLight = distances[light] else { return nil }
                let offset = project(position) - fromAnchor
                guard references.allSatisfy({ distances[$0.key] == project($0.value) - offset }) else { return nil }
                return toLight + offset
            }
            guard let value = values.first, values.areSame() else {
                throw ParseError("Cannot locate light using the reference coordinates")
            }
            return value
        }

        let sum = try diagonal { $0.x + $0.y }
        let difference = try diagonal { $0.x - $0.y }
        return "\((sum + difference) / 2),\((sum - difference) / 2)"
    }
}
