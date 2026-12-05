import Utils

public final class AoC_2021_Day13 {
    struct Point: Hashable {
        let x: Int
        let y: Int
    }

    private let dots: Set<Point>
    private let folds: [Fold]

    public convenience init(_ input: Input) throws {
        self.init(try input.wholeInput)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ contents: String) {
        let sections = contents.paragraphs
        dots = Set(sections[0].map { line in
            let coordinates = line.split(separator: ",")
            return Point(x: Int(coordinates[0])!, y: Int(coordinates[1])!)
        })
        folds = sections.dropFirst().flatMap { $0 }.map { line in
            let crease = line.split(separator: " ").last!.split(separator: "=")
            let axis = Fold.Axis(rawValue: String(crease[0]))!
            return Fold(axis: axis, position: Int(crease[1])!)
        }
    }

    public func solvePart1() -> Int {
        paper(afterFolds: 1).dots.count
    }

    public func solvePart2() -> String {
        let paper = paper(afterFolds: folds.count)
        withPuzzleTrace {
            for y in 0..<paper.height {
                print((0..<paper.width).map { x in paper.dots.contains(Point(x: x, y: y)) ? "##" : "  " }.joined())
            }
            print()
        }
        return String((0..<8).map { letter in
            let glyph = (0..<6).map { y in
                (0..<4).map { x in paper.dots.contains(Point(x: letter * 5 + x, y: y)) ? "#" : "." }.joined()
            }.joined(separator: "\n")
            return characters4x6[glyph] ?? "?"
        })
    }

    func paper(afterFolds count: Int) -> (width: Int, height: Int, dots: Set<Point>) {
        func extent(along axis: Fold.Axis, coordinate: KeyPath<Point, Int>) -> Range<Int> {
            let lastDot = self.dots.map { $0[keyPath: coordinate] }.max() ?? -1
            let lastCrease = folds.filter { $0.axis == axis }.map(\.position).max() ?? -1
            return 0..<(max(lastDot, lastCrease) + 1)
        }
        var dots = dots
        var columns = extent(along: .x, coordinate: \.x)
        var rows = extent(along: .y, coordinate: \.y)
        for fold in folds.prefix(count) {
            switch fold.axis {
            case .x:
                columns = fold.extent(afterFolding: columns)
                dots = Set(dots.map { Point(x: fold.reflect($0.x), y: $0.y) })
            case .y:
                rows = fold.extent(afterFolding: rows)
                dots = Set(dots.map { Point(x: $0.x, y: fold.reflect($0.y)) })
            }
        }
        // Keep all creases in the original coordinate system until the sheet is ready to display.
        let visibleDots = Set(dots.map { Point(x: $0.x - columns.lowerBound, y: $0.y - rows.lowerBound) })
        return (columns.count, rows.count, visibleDots)
    }

    private struct Fold {
        enum Axis: String { case x, y }

        let axis: Axis
        let position: Int

        func reflect(_ coordinate: Int) -> Int {
            coordinate <= position ? coordinate : position - (coordinate - position)
        }

        func extent(afterFolding extent: Range<Int>) -> Range<Int> {
            guard extent.contains(position) else { return extent }
            return min(extent.lowerBound, reflect(extent.upperBound - 1))..<position
        }
    }
}
