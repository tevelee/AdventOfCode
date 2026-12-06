import Algorithms
import AsyncAlgorithms
import Graphs
import Utils

public final class AoC_2022_Day18: Puzzle {
    private let input: Input

    public init(_ input: Input) {
        self.input = input
    }

    public func solvePart1() async throws -> Int {
        var lava: Set<Cube> = []
        var surface = 0
        for try await cube in input.lines.map(Cube.init) {
            guard lava.insert(cube).inserted else { continue }
            let sharedFaces = cube.neighbors.count(where: lava.contains)
            surface += 6 - 2 * sharedFaces
        }
        return surface
    }

    public func solvePart2() async throws -> Int {
        let lava = try await Set(input.lines.map(Cube.init))
        guard !lava.isEmpty else { return 0 }
        func paddedBounds(_ coordinate: KeyPath<Cube, Int>) -> ClosedRange<Int> {
            let (min, max) = lava.lazy.map { $0[keyPath: coordinate] }.minAndMax()!
            return (min - 1)...(max + 1)
        }
        let x = paddedBounds(\.x), y = paddedBounds(\.y), z = paddedBounds(\.z)
        func isAir(_ cube: Cube) -> Bool {
            x.contains(cube.x) && y.contains(cube.y) && z.contains(cube.z) && !lava.contains(cube)
        }
        let outside = Cube(x: x.lowerBound, y: y.lowerBound, z: z.lowerBound)
        let steam = reachableVertices(from: outside) { air, visit in
            for neighbor in air.neighbors where isAir(neighbor) { visit(neighbor) }
        }
        return lava.sum { $0.neighbors.count(where: steam.contains) }
    }

    private struct Cube: Hashable {
        let x, y, z: Int

        init(x: Int, y: Int, z: Int) {
            self.x = x
            self.y = y
            self.z = z
        }

        init(_ coordinates: String) throws {
            let (x, y, z) = try coordinates.split(separator: ",").elements()
            guard let x = Int(x), let y = Int(y), let z = Int(z) else {
                throw ParseError("Invalid lava cube coordinates: \(coordinates)")
            }
            self.init(x: x, y: y, z: z)
        }

        private static let faceOffsets = [(-1, 0, 0), (1, 0, 0), (0, -1, 0), (0, 1, 0), (0, 0, -1), (0, 0, 1)]

        var neighbors: some Sequence<Cube> {
            Self.faceOffsets.lazy.map { dx, dy, dz in Cube(x: x + dx, y: y + dy, z: z + dz) }
        }
    }
}
