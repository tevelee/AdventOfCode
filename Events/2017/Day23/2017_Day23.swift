import Utils

public final class AoC_2017_Day23 {
    private let instructions: [[String]]

    public init(_ input: Input) throws { instructions = try input.wholeInput.lines.map(\.words) }

    public func solvePart1() -> Int { execute(debug: true).multiplications }
    public func solvePart2() -> Int { execute(debug: false).h }

    private func execute(debug: Bool) -> (multiplications: Int, h: Int) {
        var registers = ["a": debug ? 0 : 1], pointer = 0, multiplications = 0
        func value(_ operand: String) -> Int { Int(operand) ?? registers[operand, default: 0] }
        let factorLoop = Self.factorLoop.map(\.words)
        let loopStart = instructions.indices.first { instructions[$0...].starts(with: factorLoop) }
        while instructions.indices.contains(pointer) {
            if !debug, pointer == loopStart, value("b") > 2 {
                let b = value("b")
                registers["f"] = (2...max(2, Int(Double(b).squareRoot()))).contains { b.isMultiple(of: $0) } ? 0 : 1
                registers["d"] = b
                registers["e"] = b
                registers["g"] = 0
                pointer += factorLoop.count
                continue
            }
            let words = instructions[pointer]
            let x = words[1], y = value(words[2])
            switch words[0] {
            case "set": registers[x] = y
            case "sub": registers[x, default: 0] -= y
            case "mul": registers[x, default: 0] *= y; multiplications += 1
            case "jnz" where value(x) != 0: pointer += y; continue
            default: break
            }
            pointer += 1
        }
        return (multiplications, value("h"))
    }

    // The nested loops clear f when a pair of integers from 2..<b multiplies to b.
    private static let factorLoop = [
        "set f 1", "set d 2", "set e 2", "set g d", "mul g e", "sub g b", "jnz g 2", "set f 0",
        "sub e -1", "set g e", "sub g b", "jnz g -8", "sub d -1", "set g d", "sub g b", "jnz g -13"
    ]
}
