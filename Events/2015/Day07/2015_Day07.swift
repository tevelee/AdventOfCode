import Utils

public final class AoC_2015_Day7 {
    private let gates: [String: Gate]

    public init(_ input: Input) throws {
        gates = try Dictionary(uniqueKeysWithValues: input.wholeInput.lines.map { line in
            let (expression, wire) = try line.components(separatedBy: " -> ").elements()
            return (wire, try Gate(expression))
        })
    }

    private enum Gate {
        case wire(String), not(String), binary(String, String, String)

        init(_ expression: String) throws {
            let parts = expression.split(separator: " ").map(String.init)
            switch parts.count {
            case 1: self = .wire(parts[0])
            case 2 where parts[0] == "NOT": self = .not(parts[1])
            case 3 where ["AND", "OR", "LSHIFT", "RSHIFT"].contains(parts[1]): self = .binary(parts[0], parts[1], parts[2])
            default: throw ParseError(expression)
            }
        }

        func signal(read: (String) -> UInt16) -> UInt16 {
            switch self {
            case let .wire(wire): read(wire)
            case let .not(wire): ~read(wire)
            case let .binary(left, operation, right):
                switch operation {
                case "AND": read(left) & read(right)
                case "OR": read(left) | read(right)
                case "LSHIFT": read(left) << read(right)
                default: read(left) >> read(right)
                }
            }
        }
    }

    private func signal(on target: String, overrides: [String: UInt16] = [:]) -> UInt16 {
        var signals = overrides
        func read(_ wire: String) -> UInt16 {
            if let value = UInt16(wire) ?? signals[wire] { return value }
            guard let gate = gates[wire] else { preconditionFailure("Missing wire \(wire)") }
            let value = gate.signal(read: read)
            signals[wire] = value
            return value
        }
        return read(target)
    }

    public func solvePart1(wire: String) -> Int { Int(signal(on: wire)) }
    public func solvePart2() -> Int { Int(signal(on: "a", overrides: ["b": signal(on: "a")])) }
}
