import Foundation
import Algorithms

@inlinable public func pow(_ exponent: Int, base: Int = 2) -> Int {
    precondition(exponent >= 0 && (exponent != 0 || base != 0))
    if exponent == 0 { return 1 }
    if exponent == 1 { return base }
    let halfPower = pow(exponent / 2, base: base)
    let square = halfPower * halfPower
    return exponent.isMultiple(of: 2) ? square : square * base
}

@inlinable public func product3<C: Collection>(_ c1: C, _ c2: C, _ c3: C) -> [(C.Element, C.Element, C.Element)] {
    product(product(c1, c2), c3).map { pair, third in (pair.0, pair.1, third) }
}

@inlinable public func nonNegativeModulo(of lhs: Int, by rhs: Int) -> Int {
    if rhs == -1 { return 0 }
    let remainder = lhs % rhs
    if remainder >= 0 { return remainder }
    return rhs > 0 ? remainder + rhs : remainder - rhs
}

@inlinable public func floorDiv(_ x: Int, _ y: Int) -> Int {
    let (quotient, remainder) = x.quotientAndRemainder(dividingBy: y)
    return remainder != 0 && (remainder < 0) != (y < 0) ? quotient - 1 : quotient
}

// MARK: LCM

@_disfavoredOverload
@inlinable public func lowestCommonMultiple(_ numbers: Int...) -> Int {
    lowestCommonMultiple(of: numbers)
}

@inlinable public func lowestCommonMultiple(of numbers: some Sequence<Int>) -> Int {
    numbers.reduce(1, lowestCommonMultiple)
}

@inlinable public func lowestCommonMultiple(_ a: Int, _ b: Int) -> Int {
    guard a != 0, b != 0 else { return 0 }
    return abs((a / greatestCommonDivisor(a, b)) * b)
}

extension Sequence {
    @inlinable public func lowestCommonMultiple() -> Int where Element == Int {
        Utils.lowestCommonMultiple(of: self)
    }

    @inlinable public func lowestCommonMultiple(of property: (Element) -> Int) -> Int {
        lazy.map(property).lowestCommonMultiple()
    }
}

// MARK: GCD

@_disfavoredOverload
@inlinable public func greatestCommonDivisor(_ numbers: Int...) -> Int {
    greatestCommonDivisor(of: numbers)
}

@inlinable public func greatestCommonDivisor(of numbers: some Sequence<Int>) -> Int {
    Int(numbers.lazy.map(\.magnitude).reduce(commonDivisor) ?? 1)
}

@inlinable public func greatestCommonDivisor(_ a: Int, _ b: Int) -> Int {
    Int(commonDivisor(a.magnitude, b.magnitude))
}

@usableFromInline
internal func commonDivisor(_ a: UInt, _ b: UInt) -> UInt {
    var dividend = a
    var divisor = b
    while divisor != 0 {
        (dividend, divisor) = (divisor, dividend % divisor)
    }
    return dividend
}

extension Sequence {
    @inlinable public func greatestCommonDivisor() -> Int where Element == Int {
        Utils.greatestCommonDivisor(of: self)
    }

    @inlinable public func greatestCommonDivisor(of property: (Element) -> Int) -> Int {
        lazy.map(property).greatestCommonDivisor()
    }
}

/// Solves `x * first + y * second = target` for two column vectors.
/// The numerators share a signed denominator. A zero determinant returns nil.
/// For fixed-width integer inputs, choose a scalar wide enough for all three determinants.
@inlinable public func solve2x2<Scalar: SignedNumeric>(
    _ first: (x: Scalar, y: Scalar), _ second: (x: Scalar, y: Scalar), equals target: (x: Scalar, y: Scalar)
) -> (xNumerator: Scalar, yNumerator: Scalar, denominator: Scalar)? {
    let determinant = first.x * second.y - first.y * second.x
    guard determinant != 0 else { return nil }
    return (target.x * second.y - target.y * second.x,
            first.x * target.y - first.y * target.x, determinant)
}

// MARK: Quadratic equation

@inlinable public func predictValueInQuadraticEquation(for x: Double, given values: [(x: Double, y: Double)]) -> Double {
    let (a, b, c) = quadraticFit(for: values)
    return a * x * x + b * x + c
}

/// Fits `y = a*x² + b*x + c` by least squares. An undetermined fit returns three NaNs.
@inlinable public func quadraticFit(for values: [(x: Double, y: Double)]) -> (a: Double, b: Double, c: Double) {
    guard let origin = values.first?.x,
          let second = values.first(where: { $0.x != origin })?.x,
          values.contains(where: { $0.x != origin && $0.x != second }) else { return (.nan, .nan, .nan) }
    let n = Double(values.count)
    let meanOffset = values.sum { $0.x - origin } / n
    let meanX = origin + meanOffset
    let meanY = values.sum(of: \.y) / n
    let meanSquare = values.sum {
        let x = ($0.x - origin) - meanOffset
        return x * x
    } / n

    // Center both predictors so the intercept drops out of the least-squares equations.
    var qq = 0.0, qx = 0.0, xx = 0.0, qy = 0.0, xy = 0.0
    for point in values {
        let x = (point.x - origin) - meanOffset, y = point.y - meanY
        let q = x * x - meanSquare
        qq += q * q
        qx += q * x
        xx += x * x
        qy += q * y
        xy += x * y
    }
    guard let fit = solve2x2((qq, qx), (qx, xx), equals: (qy, xy)) else { return (.nan, .nan, .nan) }
    let a = fit.xNumerator / fit.denominator
    let slopeAtMean = fit.yNumerator / fit.denominator
    let b = slopeAtMean - 2 * a * meanX
    let c = meanY - a * meanSquare - meanX * (slopeAtMean - a * meanX)
    return (a, b, c)
}
