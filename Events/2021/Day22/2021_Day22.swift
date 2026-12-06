import Utils

public final class AoC_2021_Day22: Puzzle {
    private let lines: Lines

    public init(_ input: Input) {
        lines = input.lines
    }

    public convenience init(_ inputFileURL: URL) {
        self.init(.contentsOfFile(inputFileURL))
    }

    public convenience init(_ input: String) {
        self.init(.text(input))
    }

    public func solvePart1() async throws -> Int {
        let initializationRegion = Cuboid(x: -50...50, y: -50...50, z: -50...50)
        return try await reboot(within: initializationRegion)
    }

    public func solvePart2() async throws -> Int {
        try await reboot(within: nil)
    }

    private func reboot(within bounds: Cuboid?) async throws -> Int {
        var signedCounts: [Cuboid: Int] = [:]
        for try await line in lines {
            let step = try RebootStep(line)
            let region: Cuboid
            if let bounds {
                guard let intersection = step.region.intersection(with: bounds) else { continue }
                region = intersection
            } else {
                region = step.region
            }

            // Cancel the contribution of every previous region inside the new one.
            var changes = step.turnsOn ? [region: 1] : [:]
            for (previous, signedCount) in signedCounts {
                if let overlap = region.intersection(with: previous) {
                    changes[overlap, default: 0] -= signedCount
                }
            }
            for (cuboid, change) in changes {
                signedCounts[cuboid, default: 0] += change
                if signedCounts[cuboid] == 0 { signedCounts.removeValue(forKey: cuboid) }
            }
        }
        return signedCounts.sum { cuboid, signedCount in cuboid.volume * signedCount }
    }

    private struct RebootStep {
        let turnsOn: Bool
        let region: Cuboid

        init(_ line: String) throws {
            let (action, coordinates) = try line.split(separator: " ").elements()
            let (x, y, z) = try coordinates.split(separator: ",").elements()
            guard action == "on" || action == "off" else { throw ParsingError() }
            turnsOn = action == "on"
            region = try Cuboid(x: Self.range(x, after: "x="),
                                y: Self.range(y, after: "y="),
                                z: Self.range(z, after: "z="))
        }

        private static func range(_ field: Substring, after axis: String) throws -> ClosedRange<Int> {
            guard field.hasPrefix(axis) else { throw ParsingError() }
            let (start, end) = try field.dropFirst(axis.count).split(separator: "..").elements()
            guard let lower = Int(start), let upper = Int(end), lower <= upper else { throw ParsingError() }
            return lower...upper
        }
    }

    private struct ParsingError: Error {}

    private struct Cuboid: Hashable {
        let x, y, z: ClosedRange<Int>

        var volume: Int { x.count * y.count * z.count }

        func intersection(with other: Cuboid) -> Cuboid? {
            guard x.overlaps(other.x), y.overlaps(other.y), z.overlaps(other.z) else { return nil }
            return Cuboid(x: x.clamped(to: other.x), y: y.clamped(to: other.y), z: z.clamped(to: other.z))
        }
    }
}
