import Utils

public final class AoC_2018_Day13 {
    private struct Cart {
        var position, heading: SIMD2<Int>
        var intersections = 0

        mutating func turn(on track: Character) {
            switch track {
            case "/": heading = SIMD2(-heading.y, -heading.x)
            case "\\": heading = SIMD2(heading.y, heading.x)
            case "+":
                switch intersections % 3 {
                case 0: heading = SIMD2(heading.y, -heading.x)
                case 2: heading = SIMD2(-heading.y, heading.x)
                default: break
                }
                intersections += 1
            default: break
            }
        }
    }

    private let tracks: [[Character]]
    private let carts: [Cart]

    public init(_ input: Input) throws {
        var tracks: [[Character]] = try input.wholeInput.lines.map(Array.init)
        var carts: [Cart] = []
        let directions: [Character: SIMD2<Int>] = ["^": [0,-1], ">": [1,0], "v": [0,1], "<": [-1,0]]
        for y in tracks.indices {
            for x in tracks[y].indices {
                if let heading = directions[tracks[y][x]] {
                    carts.append(Cart(position: SIMD2(x, y), heading: heading))
                    tracks[y][x] = heading.x == 0 ? "|" : "-"
                }
            }
        }
        self.tracks = tracks
        self.carts = carts
    }

    private func simulate(stoppingAtFirstCrash: Bool) -> String {
        var carts = carts
        var occupied = Dictionary(uniqueKeysWithValues: carts.enumerated().map { ($1.position, $0) })
        while occupied.count > 1 {
            let order = occupied.keys.sorted { ($0.y, $0.x) < ($1.y, $1.x) }.compactMap { occupied[$0] }
            for id in order {
                let old = carts[id].position
                guard occupied[old] == id else { continue }
                occupied[old] = nil
                let next = old &+ carts[id].heading
                carts[id].position = next
                if occupied.removeValue(forKey: next) != nil {
                    if stoppingAtFirstCrash { return "\(next.x),\(next.y)" }
                } else {
                    carts[id].turn(on: tracks[next.y][next.x])
                    occupied[next] = id
                }
            }
        }
        return occupied.keys.first.map { "\($0.x),\($0.y)" } ?? ""
    }

    public func solvePart1() -> String { simulate(stoppingAtFirstCrash: true) }
    public func solvePart2() -> String { simulate(stoppingAtFirstCrash: false) }
}
