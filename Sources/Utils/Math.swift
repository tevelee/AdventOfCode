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

// MARK: Quadratic equation

@inlinable public func predictValueInQuadraticEquation(for x: Double, given values: [(x: Double, y: Double)]) -> Double {
    let (a, b, c) = quadraticFit(for: values)
    return a * x * x + b * x + c
}

@inlinable public func quadraticFit(for values: [(x: Double, y: Double)]) -> (a: Double, b: Double, c: Double) {
    let n = Double(values.count)

    let sumX = values.sum(of: \.x)
    let sumX2 = values.sum { pow($0.x, 2) }
    let sumX3 = values.sum { pow($0.x, 3) }
    let sumX4 = values.sum { pow($0.x, 4) }

    let sumY = values.sum(of: \.y)
    let sumXY = values.sum(of: *)
    let sumX2Y = values.sum { pow($0.x, 2) * $0.y }

    let matrix = [
        [sumX4, sumX3, sumX2],
        [sumX3, sumX2, sumX],
        [sumX2, sumX, n]
    ]

    let constants = [sumX2Y, sumXY, sumY]

    // Solving the linear equations using Cramer's rule
    let determinant = { (matrix: [[Double]]) -> Double in
        let a = matrix[0][0] * (matrix[1][1] * matrix[2][2] - matrix[1][2] * matrix[2][1])
        let b = matrix[0][1] * (matrix[1][0] * matrix[2][2] - matrix[1][2] * matrix[2][0])
        let c = matrix[0][2] * (matrix[1][0] * matrix[2][1] - matrix[1][1] * matrix[2][0])
        return a - b + c
    }

    let det = determinant(matrix)

    var aMatrix = matrix
    var bMatrix = matrix
    var cMatrix = matrix

    for i in 0...2 {
        aMatrix[i][0] = constants[i]
        bMatrix[i][1] = constants[i]
        cMatrix[i][2] = constants[i]
    }

    let a = determinant(aMatrix) / det
    let b = determinant(bMatrix) / det
    let c = determinant(cMatrix) / det

    return (a, b, c)
}
