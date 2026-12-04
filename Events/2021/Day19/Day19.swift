import Algorithms
import simd
import Utils

public final class AoC_2021_Day19 {
    private typealias Point = SIMD3<Double>

    private let reports: [Int: ScannerReport]
    private lazy var scanners = locateScanners()

    public convenience init(_ input: Input) throws {
        self.init(try input.wholeInput)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ input: String) {
        reports = Dictionary(uniqueKeysWithValues: input.paragraphs.map { lines in
            let (header, coordinates) = lines.headAndTail!
            let scannerID = Int(header.wholeMatch(of: /--- scanner (\d+) ---/)!.output.1)!
            let beacons = coordinates.map { line in
                let values = line.split(separator: ",").map { Double($0)! }
                return Point(values[0], values[1], values[2])
            }
            return (scannerID, ScannerReport(beacons: Set(beacons)))
        })
    }

    public func solvePart1() -> Int {
        Set(scanners.flatMap(\.beacons)).count
    }

    public func solvePart2() -> Int {
        scanners.map(\.position).combinations(ofCount: 2).map { pair in
            let difference = pair[0] - pair[1]
            return Int(abs(difference.x) + abs(difference.y) + abs(difference.z))
        }.max() ?? 0
    }

    private func locateScanners() -> [LocatedScanner] {
        let origin = reports[0]!
        var located = [LocatedScanner(id: 0, position: .zero, beacons: Array(origin.beacons))]
        var remaining = Set(reports.keys).subtracting([0])
        var next = 0
        while next < located.count && !remaining.isEmpty {
            let reference = located[next]
            next += 1
            for id in remaining {
                let report = reports[id]!
                guard report.canOverlap(reports[reference.id]!),
                      let scanner = report.located(id: id, relativeTo: reference) else { continue }
                withPuzzleTrace { print("Aligned scanner \(id) with scanner \(reference.id)") }
                located.append(scanner)
                remaining.remove(id)
            }
        }
        precondition(remaining.isEmpty, "Every scanner must overlap a scanner connected to scanner 0")
        return located
    }

    private struct LocatedScanner {
        let id: Int
        let position: Point
        let beacons: [Point]
    }

    private struct ScannerReport {
        let beacons: Set<Point>
        let orientations: [[Point]]
        let pairDistances: [Double: Int]
        static let requiredOverlap = 12

        init(beacons: Set<Point>) {
            self.beacons = beacons
            orientations = Self.rotations.map { rotation in beacons.map { rotation * $0 } }
            var distances: [Double: Int] = [:]
            for pair in beacons.combinations(ofCount: 2) {
                distances[simd_distance_squared(pair[0], pair[1]), default: 0] += 1
            }
            pairDistances = distances
        }

        func canOverlap(_ other: ScannerReport) -> Bool {
            // Twelve shared beacons have 66 shared pairwise distances, in any orientation.
            let requiredPairs = Self.requiredOverlap * (Self.requiredOverlap - 1) / 2
            var sharedPairs = 0
            for (distance, count) in pairDistances {
                sharedPairs += min(count, other.pairDistances[distance, default: 0])
                if sharedPairs >= requiredPairs { return true }
            }
            return false
        }

        func located(id: Int, relativeTo reference: LocatedScanner) -> LocatedScanner? {
            for orientation in orientations {
                var matches: [Point: Int] = [:]
                for known in reference.beacons {
                    for observed in orientation {
                        let position = known - observed
                        matches[position, default: 0] += 1
                        if matches[position] == Self.requiredOverlap {
                            return LocatedScanner(id: id, position: position, beacons: orientation.map { $0 + position })
                        }
                    }
                }
            }
            return nil
        }

        private static let rotations: [simd_double3x3] = {
            let axes: [Point] = [Point(1, 0, 0), Point(0, 1, 0), Point(0, 0, 1)]
            let directions = axes + axes.map { -$0 }
            return directions.flatMap { x in
                directions.filter { simd_dot(x, $0) == 0 }.map { y in
                    simd_double3x3(columns: (x, y, simd_cross(x, y)))
                }
            }
        }()
    }
}

extension simd_double3x3: @retroactive Hashable {
    public func hash(into hasher: inout Hasher) {
        hasher.combine(columns.0)
        hasher.combine(columns.1)
        hasher.combine(columns.2)
    }
}
