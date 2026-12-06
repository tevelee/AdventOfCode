import Graphs
import Utils

public final class AoC_2024_Day4: Puzzle {
    private let letters: [[Character]]
    private let grid: GridGraph

    public init(_ input: Input) throws {
        letters = try input.wholeInput.lines.map(Array.init)
        grid = GridGraph(covering: letters, allowedDirections: .all)
    }

    public func solvePart1() -> Int {
        grid.vertices().filter { letter(at: $0) == "X" }.sum { start in
            grid.allowedDirections.count { direction in
                grid.ray(from: start, toward: direction).lazy.map(letter)
                    .starts(with: "XMAS", by: ==)
            }
        }
    }

    public func solvePart2() -> Int {
        grid.vertices().count { center in
            letter(at: center) == "A" && crossesMAS(at: center, along: .downRight)
                && crossesMAS(at: center, along: .downLeft)
        }
    }

    private func crossesMAS(at center: GridGraph.Vertex, along diagonal: GridDirection) -> Bool {
        let first = letter(at: center.moved(diagonal, by: -1))
        let last = letter(at: center.moved(diagonal))
        return (first == "M" && last == "S") || (first == "S" && last == "M")
    }

    private func letter(at point: GridGraph.Vertex) -> Character? {
        letters[safe: point.y]?[safe: point.x]
    }
}
