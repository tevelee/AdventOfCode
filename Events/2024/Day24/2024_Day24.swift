import Utils

public final class AoC_2024_Day24 {
    private let registers: [String: Value]
    private let instructions: [Instruction]

    public init(_ input: Input) throws {
        let (registers, instructions) = try input.wholeInput.paragraphs.elements()
        self.instructions = instructions.compactMap { line in
            guard let match = line.wholeMatch(of: /(?<lhs>.*) (?<gate>.*) (?<rhs>.*) -> (?<result>.*)/),
                  let gate = Gate(rawValue: String(match.gate).lowercased()) else {
                return nil
            }
            return Instruction(gate: gate, lhs: String(match.lhs), rhs: String(match.rhs), output: String(match.result))
        }
        self.registers = registers.reduce(into: [:]) { output, line in
            guard let match = line.wholeMatch(of: /(?<name>.*): (?<value>[01])/) else { return }
            output[String(match.name)] = .set(match.value == "1")
        } + self.instructions.reduce(into: [:]) { $0[$1.output] = .unset }
    }

    private lazy var xRegisters = registers(prefixed: "x")
    private lazy var yRegisters = registers(prefixed: "y")
    private lazy var zRegisters = registers(prefixed: "z")

    public func solvePart1() -> Int {
        simulate(instructions: instructions, registers: registers)
    }

    private func simulate(instructions: [Instruction], registers: [String: Value]) -> Int {
        var registers = registers
        var last = registers
        while zRegisters.contains(where: { registers[$0] == .unset }) {
            for instruction in instructions {
                if case .set(let lhs) = registers[instruction.lhs], case .set(let rhs) = registers[instruction.rhs] {
                    registers[instruction.output] = .set(instruction.gate.evaluate(lhs, rhs))
                }
            }
            if last == registers {
                return -1
            }
            last = registers
        }
        return value(of: zRegisters, in: registers)
    }

    public func solvePart2() -> String? {
        let adder = RippleCarryAdder(x: xRegisters.reversed(), y: yRegisters.reversed(), z: zRegisters.reversed())
        return adder.swappedWires(in: instructions)?.sorted().joined(separator: ",")
    }

    private func registers(prefixed prefix: String) -> [String] {
        registers.keys.filter { $0.hasPrefix(prefix) }.sorted().reversed()
    }

    private func value(of selection: [String], in registers: [String: Value]) -> Int {
        Int(selection.map { registers[$0]?.value == true ? "1" : "0" }.joined(), radix: 2)!
    }
}

private struct RippleCarryAdder {
    let x, y, z: [String]

    private struct Swap {
        let first, second: String
    }

    private enum Mismatch: Error {
        case wrongOutput(actual: String, expected: String)
        case missingGate(Gate, String, String)
    }

    func swappedWires(in instructions: [Instruction], alreadySwapped: Set<String> = []) -> Set<String>? {
        guard !x.isEmpty, x.count == y.count, z.count == x.count + 1 else { return nil }
        let candidates: [[Swap]]
        do {
            try verify(instructions)
            return alreadySwapped
        } catch {
            switch error {
            case let .wrongOutput(actual, expected):
                candidates = [[Swap(first: actual, second: expected)]]
            case let .missingGate(gate, lhs, rhs):
                // Either input wire can have been swapped. Try the gates that could
                // fill this role, preferring those that already have one correct input.
                candidates = instructions.filter { $0.gate == gate }.flatMap { candidate in
                    [[(lhs, candidate.lhs), (rhs, candidate.rhs)],
                     [(lhs, candidate.rhs), (rhs, candidate.lhs)]].map { pairs in
                        pairs.compactMap { a, b in a == b ? nil : Swap(first: a, second: b) }
                    }
                }.sorted { $0.count < $1.count }
            }
        }

        let outputs = Dictionary(uniqueKeysWithValues: instructions.enumerated().map { ($1.output, $0) })
        for swaps in candidates {
            let wires = Set(swaps.flatMap { [$0.first, $0.second] })
            guard !swaps.isEmpty, wires.count == 2 * swaps.count,
                  wires.isDisjoint(with: alreadySwapped), alreadySwapped.count + wires.count <= 8,
                  wires.allSatisfy({ outputs[$0] != nil }) else { continue }
            var repaired = instructions
            for swap in swaps {
                repaired[outputs[swap.first]!].output = swap.second
                repaired[outputs[swap.second]!].output = swap.first
            }
            if let result = swappedWires(in: repaired, alreadySwapped: alreadySwapped.union(wires)) {
                return result
            }
        }
        return nil
    }

    private func verify(_ circuit: [Instruction]) throws(Mismatch) {
        func output(_ gate: Gate, _ lhs: String, _ rhs: String) throws(Mismatch) -> String {
            guard let instruction = circuit.first(where: { instruction in
                instruction.gate == gate && ((instruction.lhs == lhs && instruction.rhs == rhs)
                    || (instruction.lhs == rhs && instruction.rhs == lhs))
            }) else { throw .missingGate(gate, lhs, rhs) }
            return instruction.output
        }

        func expect(_ wire: String, at output: String) throws(Mismatch) {
            guard wire == output else { throw .wrongOutput(actual: wire, expected: output) }
        }

        try expect(output(.xor, x[0], y[0]), at: z[0])
        var carry = try output(.and, x[0], y[0])
        for bit in x.indices.dropFirst() {
            let propagate = try output(.xor, x[bit], y[bit])
            let generate = try output(.and, x[bit], y[bit])
            try expect(output(.xor, propagate, carry), at: z[bit])
            let propagatedCarry = try output(.and, propagate, carry)
            carry = try output(.or, generate, propagatedCarry)
        }
        try expect(carry, at: z[x.count])
    }
}

private struct Instruction {
    let gate: Gate
    let lhs: String
    let rhs: String
    var output: String
}

private enum Value: Equatable {
    case unset
    case set(Bool)

    var value: Bool? {
        switch self {
            case .unset: nil
            case .set(let value): value
        }
    }
}

private enum Gate: String {
    case and, or, xor

    func evaluate(_ lhs: Bool, _ rhs: Bool) -> Bool {
        switch self {
        case .and: lhs && rhs
        case .or: lhs || rhs
        case .xor: lhs != rhs
        }
    }
}
