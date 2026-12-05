import Utils

public final class AoC_2017_Day24 {
    private struct Component {
        let left, right: Int
        var strength: Int { left + right }
        func otherPort(than port: Int) -> Int { left == port ? right : left }
    }
    private let components: [Component]
    private let byPort: [Int: [Int]]

    public init(_ input: Input) throws {
        components = try input.wholeInput.lines.map { line in
            let (left, right) = try line.integers.elements()
            return Component(left: left, right: right)
        }
        var byPort: [Int: [Int]] = [:]
        for (i, component) in components.enumerated() {
            byPort[component.left, default: []].append(i)
            if component.right != component.left { byPort[component.right, default: []].append(i) }
        }
        self.byPort = byPort
    }

    private lazy var bridges: (strongest: Int, longestStrength: Int) = {
        var used = Array(repeating: false, count: components.count)
        var strongest = 0, longest = (length: 0, strength: 0)
        func extend(from port: Int, length: Int, strength: Int) {
            strongest = max(strongest, strength)
            if (length, strength) > longest { longest = (length, strength) }
            let options = byPort[port, default: []]
            // A component with identical ends can always be used before leaving this port.
            let loop = options.first { !used[$0] && components[$0].left == components[$0].right }
            for index in options where !used[index] && (loop == nil || index == loop) {
                let next = components[index]
                used[index] = true
                extend(from: next.otherPort(than: port), length: length + 1, strength: strength + next.strength)
                used[index] = false
            }
        }
        extend(from: 0, length: 0, strength: 0)
        return (strongest, longest.strength)
    }()

    public func solvePart1() -> Int { bridges.strongest }
    public func solvePart2() -> Int { bridges.longestStrength }
}
