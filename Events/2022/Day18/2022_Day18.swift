import Algorithms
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
        let lava = try await Set(input.lines.map(Cube.init).collect())
        guard !lava.isEmpty else { return 0 }
        func paddedBounds(_ coordinate: KeyPath<Cube, Int>) -> ClosedRange<Int> {
            let (min, max) = lava.lazy.map { $0[keyPath: coordinate] }.minAndMax()!
            return (min - 1)...(max + 1)
        }
        let x = paddedBounds(\.x), y = paddedBounds(\.y), z = paddedBounds(\.z)
        let outside = Cube(x: x.lowerBound, y: y.lowerBound, z: z.lowerBound)
        var steam: Set<Cube> = [outside]
        var frontier = [outside]
        var exteriorSurface = 0
        while let air = frontier.popLast() {
            for neighbor in air.neighbors {
                if lava.contains(neighbor) {
                    exteriorSurface += 1
                } else if x.contains(neighbor.x), y.contains(neighbor.y), z.contains(neighbor.z),
                          steam.insert(neighbor).inserted {
                    frontier.append(neighbor)
                }
            }
        }
        return exteriorSurface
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

        var neighbors: [Cube] {
            [Cube(x: x - 1, y: y, z: z), Cube(x: x + 1, y: y, z: z),
             Cube(x: x, y: y - 1, z: z), Cube(x: x, y: y + 1, z: z),
             Cube(x: x, y: y, z: z - 1), Cube(x: x, y: y, z: z + 1)]
        }
    }
}
