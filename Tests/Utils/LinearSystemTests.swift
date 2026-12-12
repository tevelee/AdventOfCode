import Testing
import Utils

private struct LinearSystemTests {
    private enum Variable: Hashable { case a, b, c }
    private typealias System = LinearSystem<Variable>

    @Test
    func twoColumnSolvePreservesFractionalWeightsAndDetectsSingularity() throws {
        let weights = try #require(solve2x2((0, 3), (2, 0), equals: (-1, 2)))
        #expect(weights.xNumerator * 3 == weights.denominator * 2)
        #expect(weights.yNumerator * 2 == -weights.denominator)
        #expect(solve2x2((1, 2), (2, 4), equals: (3, 6)) == nil)
    }

    @Test
    func solvesMultipleRightHandSidesExactly() throws {
        var system = try System { variable in
            let a = variable(.a)
            let b = variable(.b)
            a + a - b == [3, 0, Int.max]
            a - b == [0, 2, -1]
        }
        #expect(system.solution(for: .a) == .unique([3, -2, .init(Int.max) + 1]))
        #expect(system.solution(for: .b) == .unique([3, -4, .init(Int.max) + 2]))
    }

    @Test
    func scalesEveryTermBeyondMachinePrecision() throws {
        var system = try System { variable in
            let sum = Int.max * (variable(.a) + variable(.b))
            2 * sum - sum == Int.max
            variable(.b) == 2
        }
        #expect(system.solution(for: .a) == .unique([-1]))
    }

    @Test(arguments: [false, true])
    func buildsEquationsWithAnOptionalAnchor(anchored: Bool) throws {
        var system = try LinearSystem { value in
            for name in ["A", "B"] {
                value(name) == value("C")
            }
            if anchored {
                value("A") == 7
            }
        }
        #expect(system.solution(for: "B") == (anchored ? .unique([7]) : .underdetermined))
    }

    @Test
    func equationsBetweenExpressionsApplyInEveryDimension() throws {
        let a = System.Expression(.a)
        let b = System.Expression(.b)
        var inferred = try System([2 * a == b, b == SIMD3<Int16>(6, -8, 10)])
        #expect(inferred.solution(for: .a) == .unique([3, -4, 5]))

        var scalar = try System([2 * a == a])
        #expect(scalar.solution(for: .a) == .unique([0]))

        var plane = try System([2 * a == a], dimensions: 2)
        #expect(plane.solution(for: .a) == .unique([0, 0]))

        #expect(throws: System.InvalidSystem.invalidRightHandSideCount) {
            try System([a == b, a == [Int]()])
        }
    }

    @Test
    func scalesAndMovesVectorOffsetsAcrossTheEqualsSign() throws {
        let a = System.Expression(.a)
        var system = try System([
            2 * (a + SIMD2(1, -3)) == a + SIMD2(6, -8),
        ])
        #expect(system.solution(for: .a) == .unique([4, -2]))
        #expect(throws: System.InvalidSystem.invalidRightHandSideCount) {
            try System([a + SIMD2(1, 2) == a + SIMD3(1, 2, 3)])
        }
    }

    @Test
    func distinguishesFractionalFreeAndConflictingVariables() throws {
        var system = try System { variable in
            let a = variable(.a)
            let b = variable(.b)
            2 * a == 3
            b == b + 1
            a + b == a + b
        }
        #expect(system.solution(for: .a) == .nonintegral)
        #expect(system.solution(for: .b) == .inconsistent)
        #expect(system.solution(for: .c) == .underdetermined)
    }

    @Test
    func cancellationKeepsIndependentComponentsSeparate() throws {
        var system = try System { variable in
            let a = variable(.a)
            let b = variable(.b)
            a - a + b == 7
            a == a + 1
            variable(.c) == variable(.c)
        }
        #expect(system.solution(for: .b) == .unique([7]))
        #expect(system.solution(for: .c) == .underdetermined)
        #expect(system.solution(for: .a) == .inconsistent)
    }

    @Test
    func eliminatesNegativePivotsWithASharedFactor() throws {
        var system = try System { variable in
            let a = variable(.a)
            let b = variable(.b)
            -6 * a + 2 * b == 0
            4 * a + b == 7
        }
        #expect(system.solution(for: .a) == .unique([1]))
        #expect(system.solution(for: .b) == .unique([3]))
    }

    @Test
    func rejectsIncompatibleDimensionsAndContradictoryConstants() {
        #expect(throws: System.InvalidSystem.invalidRightHandSideCount) {
            try System([.init([(.a, 1)], equals: [1]), .init([(.b, 1)], equals: [1, 2])])
        }
        #expect(throws: System.InvalidSystem.inconsistentConstant) {
            try System([.init([], equals: [1])])
        }
    }
}
