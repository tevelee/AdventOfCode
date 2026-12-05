import Utils

public final class AoC_2020_Day17 {
    private typealias Cube = SIMD4<Int>
    private let initial: Set<Cube>

    public init(_ input: Input) throws {
        initial = try Set(input.wholeInput.lines.enumerated().flatMap { y, row in
            row.enumerated().compactMap { x, cell in cell == "#" ? Cube(x, y, 0, 0) : nil }
        })
    }

    private func activeCubes(after cycles: Int, fourthDimension: ClosedRange<Int>) -> Int {
        var offsets: [Cube] = []
        for x in -1...1 {
            for y in -1...1 {
                for z in -1...1 {
                    for w in fourthDimension {
                        let offset = Cube(x, y, z, w)
                        if offset != .zero { offsets.append(offset) }
                    }
                }
            }
        }
        var active = initial
        for _ in 0..<cycles {
            var neighbors: [Cube: Int] = [:]
            for cube in active {
                for offset in offsets { neighbors[cube &+ offset, default: 0] += 1 }
            }
            active = Set(neighbors.compactMap { cube, count in
                count == 3 || (count == 2 && active.contains(cube)) ? cube : nil
            })
        }
        return active.count
    }

    public func solvePart1(cycles: Int) -> Int { activeCubes(after: cycles, fourthDimension: 0...0) }
    public func solvePart2(cycles: Int) -> Int { activeCubes(after: cycles, fourthDimension: -1...1) }
}
