/// The smallest nonnegative Int satisfying every congruence, including non-coprime moduli.
package func chineseRemainder(_ congruences: [(remainder: Int, modulus: Int)]) -> Int? {
    var solution: Int128 = 0, period: Int128 = 1
    for (remainder, modulus) in congruences {
        guard modulus > 0 else { return nil }
        let modulus = Int128(modulus)
        let difference = Int128(remainder) - solution
        // Once the period exceeds Int.max, this is the only representable candidate left.
        if period > Int.max {
            guard difference.isMultiple(of: modulus) else { return nil }
            continue
        }

        // Solve period * steps ≡ difference (mod modulus) using Bézout's identity.
        let (divisor, coefficient) = bezoutCoefficient(of: period % modulus, modulo: modulus)
        guard difference.isMultiple(of: divisor) else { return nil }
        let reducedModulus = modulus / divisor
        let steps = ((difference / divisor * coefficient) % reducedModulus + reducedModulus) % reducedModulus
        solution += steps * period
        guard solution <= Int.max else { return nil }
        period *= reducedModulus
    }
    return Int(solution)
}

private func bezoutCoefficient(of value: Int128, modulo modulus: Int128) -> (divisor: Int128, coefficient: Int128) {
    var (a, b) = (value, modulus)
    var (x, y): (Int128, Int128) = (1, 0)
    while b != 0 {
        let quotient = a / b
        (a, b) = (b, a % b)
        (x, y) = (y, x - quotient * y)
    }
    return (a, x)
}
