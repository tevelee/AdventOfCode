import Utils

public final class AoC_2020_Day20 {
    private typealias Image = [[Character]]

    private struct Tile {
        let id: Int
        let pixels: Image
        let top, bottom, left, right: String

        init(id: Int, pixels: Image) {
            self.id = id
            self.pixels = pixels
            top = String(pixels.first!)
            bottom = String(pixels.last!)
            left = String(pixels.map { $0.first! })
            right = String(pixels.map { $0.last! })
        }

        var edges: [String] { [top, bottom, left, right] }
    }

    private let tiles: [Tile]
    private let side: Int
    private lazy var assembled = assemble()

    public init(_ input: Input) throws {
        tiles = try input.wholeInput.paragraphs.map { block in
            guard let header = block.first, let id = header.integers.first else { throw ParseError("Missing tile ID") }
            let pixels = block.dropFirst().map(Array.init)
            guard !pixels.isEmpty, pixels.allSatisfy({ $0.count == pixels.count }) else { throw ParseError(header) }
            return Tile(id: id, pixels: pixels)
        }
        side = Int(Double(tiles.count).squareRoot())
        guard side > 0, side * side == tiles.count, Set(tiles.map(\.id)).count == tiles.count,
              tiles.allSatisfy({ $0.pixels.count == tiles[0].pixels.count }) else { throw ParseError("Invalid tile set") }
    }

    private func orientations(of image: Image) -> [Image] {
        var rotated = image
        var views: [Image] = []
        for _ in 0..<4 {
            views.append(rotated)
            views.append(rotated.map { Array($0.reversed()) })
            rotated = rotated.rotatedClockwise()
        }
        return views
    }

    private func assemble() -> [Tile] {
        func edgeKey(_ edge: String) -> String { min(edge, String(edge.reversed())) }
        var owners: [String: Set<Int>] = [:]
        for tile in tiles {
            for edge in tile.edges { owners[edgeKey(edge), default: []].insert(tile.id) }
        }
        func outsideEdge(_ edge: String) -> Bool { owners[edgeKey(edge)]?.count == 1 }
        let corner = tiles.first { $0.edges.count(where: outsideEdge) == 2 }
        let views = tiles.flatMap { tile in orientations(of: tile.pixels).map { Tile(id: tile.id, pixels: $0) } }
        let byTop = Dictionary(grouping: views, by: \.top)
        let byLeft = Dictionary(grouping: views, by: \.left)
        var placed: [Tile] = []
        var used: Set<Int> = []

        func placeNext() -> Bool {
            let index = placed.count
            if index == tiles.count { return true }
            let row = index / side, column = index % side
            let top = row > 0 ? placed[index - side].bottom : nil
            let left = column > 0 ? placed[index - 1].right : nil
            let choices = left.map { byLeft[$0, default: []] } ?? top.map { byTop[$0, default: []] } ?? views
            for tile in choices where !used.contains(tile.id) {
                if index == 0, let corner, tile.id != corner.id { continue }
                if let top, tile.top != top { continue }
                if column + 1 < side, outsideEdge(tile.right) { continue }
                if row + 1 < side, outsideEdge(tile.bottom) { continue }
                used.insert(tile.id)
                placed.append(tile)
                if placeNext() { return true }
                placed.removeLast()
                used.remove(tile.id)
            }
            return false
        }
        return placeNext() ? placed : []
    }

    public func solvePart1() -> Int {
        guard !assembled.isEmpty else { return 0 }
        let corners = Set([0, side - 1, (side - 1) * side, side * side - 1])
        return corners.product { assembled[$0].id }
    }

    private func stitchedImage() -> Image {
        guard let tile = assembled.first, tile.pixels.count > 2 else { return [] }
        return (0..<side).flatMap { row in
            (1..<(tile.pixels.count - 1)).map { y in
                (0..<side).flatMap { column in assembled[row * side + column].pixels[y].dropFirst().dropLast() }
            }
        }
    }

    public func solvePart2() -> Int {
        let monster = ["                  # ", "#    ##    ##    ###", " #  #  #  #  #  #   "]
        let markings = monster.enumerated().flatMap { y, row in
            row.enumerated().compactMap { x, pixel in pixel == "#" ? SIMD2(x, y) : nil }
        }
        let image = stitchedImage()
        let waves = image.joined().count { $0 == "#" }
        guard image.count >= monster.count, let width = image.first?.count, width >= monster[0].count else { return waves }
        let covered = orientations(of: image).maxValue { view in
            var occupied: Set<SIMD2<Int>> = []
            for y in 0...(view.count - monster.count) {
                for x in 0...(width - monster[0].count) where markings.allSatisfy({ view[y + $0.y][x + $0.x] == "#" }) {
                    occupied.formUnion(markings.map { SIMD2(x + $0.x, y + $0.y) })
                }
            }
            return occupied.count
        }
        return waves - (covered ?? 0)
    }
}
