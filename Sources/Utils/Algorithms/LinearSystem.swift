package import BigInt
import Collections
import Graphs

/// Exact linear equations with named unknowns and one or more right-hand sides.
/// A lookup reduces and caches the equations connected to its variable. A variable
/// can have a unique value even when others in its component are undetermined.
package struct LinearSystem<Variable: Hashable> {
    package enum Solution: Equatable {
        case unique([BigInt])
        case underdetermined
        case inconsistent
        case nonintegral
    }

    package enum InvalidSystem: Error {
        case invalidRightHandSideCount
        case inconsistentConstant
    }

    fileprivate enum Operand {
        case variable(Variable)
        case constant([BigInt])
    }

    fileprivate typealias Term = (operand: Operand, coefficient: BigInt)

    /// A sum of integer multiples of variables and constants.
    package struct Expression {
        fileprivate let terms: [Term]

        package init(_ variable: Variable) {
            terms = [(.variable(variable), 1)]
        }

        fileprivate init(constants: [some BinaryInteger]) {
            terms = [(.constant(constants.map { BigInt($0) }), 1)]
        }

        fileprivate init(terms: [Term]) {
            self.terms = terms
        }

        package static func + (lhs: Self, rhs: Self) -> Self {
            Self(terms: lhs.terms + rhs.terms)
        }

        package static func + (lhs: Self, rhs: some BinaryInteger) -> Self {
            lhs + Self(constants: [rhs])
        }

        package static func + <Vector: SIMD>(lhs: Self, rhs: Vector) -> Self where Vector.Scalar: BinaryInteger {
            lhs + Self(constants: rhs.indices.map { rhs[$0] })
        }

        package static func - (lhs: Self, rhs: Self) -> Self {
            Self(terms: lhs.terms + rhs.terms.map { ($0.operand, -$0.coefficient) })
        }

        /// Multiplies every coefficient by the given factor.
        package static func * (factor: some BinaryInteger, expression: Self) -> Self {
            let scale = BigInt(factor)
            return Self(terms: expression.terms.map { ($0.operand, scale * $0.coefficient) })
        }

        /// Forms a scalar equation.
        package static func == (lhs: Self, rhs: some BinaryInteger) -> Equation {
            Equation(lhs, equals: [rhs])
        }

        /// Forms an equation with one constant per right-hand side.
        package static func == (lhs: Self, rhs: [some BinaryInteger]) -> Equation {
            Equation(lhs, equals: rhs)
        }

        /// Forms an equation with one right-hand side per vector component.
        package static func == <Vector: SIMD>(lhs: Self, rhs: Vector) -> Equation where Vector.Scalar: BinaryInteger {
            Equation(lhs, equals: rhs.indices.map { rhs[$0] })
        }

        /// Forms an equation that holds in every dimension of the system.
        package static func == (lhs: Self, rhs: Self) -> Equation {
            Equation(lhs, equals: rhs)
        }
    }

    package struct Equation {
        // All terms are on the left of the equals sign.
        fileprivate let terms: [Term]

        fileprivate var dimensions: Int? {
            for case let (.constant(values), _) in terms { return values.count }
            return nil
        }

        fileprivate init(_ lhs: Expression, equals rhs: Expression) {
            terms = (lhs - rhs).terms
        }

        /// Equates an expression to one constant per right-hand side.
        package init(_ expression: Expression, equals constants: [some BinaryInteger]) {
            self.init(expression, equals: Expression(constants: constants))
        }

        /// Repeated terms add. Each entry in the right-hand side is solved independently.
        package init<Integer: BinaryInteger>(_ terms: [(Variable, Integer)], equals constants: [Integer]) {
            let expression = Expression(terms: terms.map { variable, coefficient in
                (.variable(variable), BigInt(coefficient))
            })
            self.init(expression, equals: constants)
        }
    }

    private struct Row {
        let columns: [Int]
        var coefficients: [Int: BigInt]
        var constants: [BigInt]

        var isContradiction: Bool {
            coefficients.isEmpty && constants.contains { $0 != 0 }
        }

        init(_ equation: Equation, dimensions: Int, variables: inout OrderedSet<Variable>) throws(InvalidSystem) {
            var combined: [Int: BigInt] = [:]
            constants = Array(repeating: 0, count: dimensions)
            for (operand, coefficient) in equation.terms {
                switch operand {
                    case let .variable(name):
                        guard coefficient != 0 else { continue }
                        let column = variables.append(name).index
                        combined[column, default: 0] += coefficient
                    case let .constant(values):
                        guard values.count == dimensions else { throw .invalidRightHandSideCount }
                        for i in values.indices { constants[i] -= coefficient * values[i] }
                }
            }
            coefficients = combined.filter { $0.value != 0 }
            // A contradiction such as a - a = 1 still belongs to a's component.
            columns = Array(coefficients.isEmpty ? combined.keys : coefficients.keys)
        }

        mutating func eliminate(_ column: Int, using pivot: Self) {
            guard let coefficient = coefficients.removeValue(forKey: column) else { return }
            let pivotCoefficient = pivot.coefficients[column]!
            let (quotient, remainder) = coefficient.quotientAndRemainder(dividingBy: pivotCoefficient)
            let pivotScale: BigInt
            if remainder.isZero {
                pivotScale = quotient
            } else {
                // Scale the row just enough to cancel this column using integer arithmetic.
                let divisor = coefficient.greatestCommonDivisor(with: pivotCoefficient)
                let rowScale = pivotCoefficient / divisor
                coefficients = coefficients.mapValues { $0 * rowScale }
                constants = constants.map { $0 * rowScale }
                pivotScale = coefficient / divisor
            }
            for (other, value) in pivot.coefficients where other != column {
                coefficients[other, default: 0] -= value * pivotScale
                if coefficients[other] == 0 { coefficients.removeValue(forKey: other) }
            }
            for i in constants.indices {
                constants[i] -= pivot.constants[i] * pivotScale
            }
        }

        func solution(for pivot: Int) -> Solution {
            guard coefficients.count == 1, let scale = coefficients[pivot] else { return .underdetermined }
            var values: [BigInt] = []
            for constant in constants {
                let (value, remainder) = constant.quotientAndRemainder(dividingBy: scale)
                guard remainder == 0 else { return .nonintegral }
                values.append(value)
            }
            return .unique(values)
        }
    }

    private let variables: OrderedSet<Variable>
    private let rows: [Row]
    private let rowIndicesByColumn: [[Int]]
    private var solutions: [Solution?]

    /// Builds a system from equations. Call the closure's argument with a name to use that variable.
    package init(
        dimensions: Int? = nil,
        @ArrayBuilder<Equation> equations: (_ variable: (Variable) -> Expression) throws -> [Equation]
    ) throws {
        try self.init(equations(Expression.init), dimensions: dimensions)
    }

    /// Infers the dimension from a constant vector, defaulting to one for homogeneous systems.
    package init(_ equations: [Equation], dimensions: Int? = nil) throws(InvalidSystem) {
        let width = dimensions ?? equations.lazy.compactMap(\.dimensions).first ?? 1
        guard width > 0 else { throw .invalidRightHandSideCount }
        var variables = OrderedSet<Variable>()
        rows = try equations.map { equation throws(InvalidSystem) in
            try Row(equation, dimensions: width, variables: &variables)
        }
        self.variables = variables
        var rowIndices = Array(repeating: [Int](), count: variables.count)
        for (index, row) in rows.enumerated() {
            if row.coefficients.isEmpty {
                guard row.isContradiction else { continue }
                guard !row.columns.isEmpty else { throw .inconsistentConstant }
            }
            for column in row.columns { rowIndices[column].append(index) }
        }
        rowIndicesByColumn = rowIndices
        solutions = Array(repeating: nil, count: variables.count)
    }

    /// Returns integral values in right-hand-side order, or the reason they cannot be determined.
    package mutating func solution(for variable: Variable) -> Solution {
        guard let column = variables.firstIndex(of: variable) else { return .underdetermined }
        if let cached = solutions[column] { return cached }
        solveComponent(containing: column)
        return solutions[column]!
    }

    private mutating func solveComponent(containing column: Int) {
        var rowIndices = Set<Int>()
        let columns = reachableVertices(from: column) { column, visit in
            for index in rowIndicesByColumn[column] where rowIndices.insert(index).inserted {
                rows[index].columns.forEach(visit)
            }
        }

        // Eliminate in column order so each pivot depends only on later columns.
        var pivots: [Int: Row] = [:]
        for index in rowIndices.sorted() {
            var row = rows[index]
            while let first = row.coefficients.keys.min() {
                guard let pivot = pivots[first] else {
                    pivots[first] = row
                    break
                }
                row.eliminate(first, using: pivot)
            }
            if row.isContradiction {
                for column in columns { solutions[column] = .inconsistent }
                return
            }
        }

        // Keep free variables symbolic until their coefficients cancel.
        for column in columns.sorted(by: >) {
            guard var row = pivots[column] else {
                solutions[column] = .underdetermined
                continue
            }
            for other in row.coefficients.keys where other != column {
                if let resolved = pivots[other] { row.eliminate(other, using: resolved) }
            }
            pivots[column] = row
            solutions[column] = row.solution(for: column)
        }
    }
}
