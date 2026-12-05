import Graphs
import Utils

public final class AoC_2019_Day11 {
    private typealias Panel = GridGraph.Vertex
    private let program: [Int]

    public convenience init(_ input: Input) throws { try self.init(program: input.wholeInput.integers) }
    package init(program: [Int]) { self.program = program }

    private func paint(startingOnWhite: Bool) -> [Panel: Int] {
        var computer = IntcodeComputer(program)
        var panel = Panel(x: 0, y: 0)
        var heading = GridDirection.up
        var hull: [Panel: Int] = [:]
        var startingColor = startingOnWhite ? 1 : 0
        while true {
            switch computer.nextEvent() {
            case .needsInput:
                computer.input.append(hull[panel, default: startingColor])
            case .output(let color):
                guard case .output(let turn) = computer.nextEvent() else { return hull }
                hull[panel] = color
                startingColor = 0
                heading = turn == 0 ? heading.quarterTurns.left : heading.quarterTurns.right
                panel = panel.moved(heading)
            case .halted: return hull
            }
        }
    }

    public func solvePart1() -> Int { paint(startingOnWhite: false).count }

    package func paintedHull(startingOnWhite: Bool) -> String {
        let white = paint(startingOnWhite: startingOnWhite).compactMap { $0.value == 1 ? $0.key : nil }
        guard let x = white.minAndMaxValues(of: \.x), let y = white.minAndMaxValues(of: \.y) else { return "" }
        let lit = Set(white)
        return (y.min...y.max).map { row in
            (x.min...x.max).map { lit.contains(Panel(x: $0, y: row)) ? "#" : "." }.joined()
        }.joined(separator: "\n")
    }

    public func solvePart2() -> String {
        let rows = paintedHull(startingOnWhite: true).components(separatedBy: "\n")
        return BlockLetters4x6.read(((rows.first?.count ?? 0) + 1) / 5, from: rows)
    }
}
