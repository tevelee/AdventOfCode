import Utils

public final class AoC_2015_Day25 {
    private let row, column: Int
    public init(_ input: Input) throws { (row, column) = try input.wholeInput.integers.elements() }

    package func code(row: Int, column: Int) -> Int {
        let diagonal = row + column - 2
        var exponent = diagonal * (diagonal + 1) / 2 + column - 1
        let modulus = 33_554_393
        var value = 20_151_125, multiplier = 252_533
        while exponent > 0 {
            if !exponent.isMultiple(of: 2) { value = value * multiplier % modulus }
            multiplier = multiplier * multiplier % modulus
            exponent /= 2
        }
        return value
    }

    public func solvePart1() -> Int { code(row: row, column: column) }
}
