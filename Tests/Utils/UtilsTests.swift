import Testing
import Utils

@Test func quadraticFitUsesAllSamplesAndAllowsFractionalCoefficients() {
    let noise = [1.0, -4.0, 6.0, -4.0, 1.0]
    let samples = zip(8...12, noise).map { index, error in
        let x = Double(index)
        return (x: x, y: 0.5 * x * x - 2 * x + 3 + error)
    }
    let fit = quadraticFit(for: samples)
    #expect(abs(fit.a - 0.5) < 1e-10)
    #expect(abs(fit.b + 2) < 1e-10)
    #expect(abs(fit.c - 3) < 1e-10)

    let singular = quadraticFit(for: [(0.1, 1), (0.2, 2), (0.1, 3)])
    #expect(singular.a.isNaN && singular.b.isNaN && singular.c.isNaN)
}

@Test func extremaKeepTiesInOrderAndScoreEachElementOnce() {
    let words = ["aa", "b", "ccc", "d", "eee"]
    var inspected: [String] = []
    let longest = words.maxima { word in
        inspected.append(word)
        return word.count
    }
    #expect(inspected == words)
    #expect(longest == ["ccc", "eee"])
    #expect(words.minima(by: \.count) == ["b", "d"])
    #expect([Int]().maxima(by: \.self).isEmpty)
}

private struct CollectionPairs {
    @Test
    func slicePairsPreserveOrderAndRepeatedElements() {
        let letters = ["skip", "a", "b", "a"].dropFirst()
        #expect(letters.allPairs().map(+) == ["ab", "aa", "ba"])
    }
}

private struct IntegerArithmetic {
    @Test
    func integerPowers() {
        #expect(pow(5, base: 0) == 0)
        #expect(pow(0, base: 7) == 1)
        #expect(pow(7, base: -3) == -2_187)
        #expect(pow(63, base: -2) == Int.min)
    }

    @Test
    func floorDivisionAndRemainders() {
        #expect(floorDiv(Int.min, 3) == Int.min / 3 - 1)
        #expect(floorDiv(7, -3) == -3)
        #expect(nonNegativeModulo(of: -7, by: -3) == 2)
        #expect(nonNegativeModulo(of: Int.min, by: -1) == 0)
    }

    @Test
    func commonFactors() {
        #expect(lowestCommonMultiple(Int.max, Int.max) == Int.max)
        #expect(lowestCommonMultiple(0, 0) == 0)
        #expect(lowestCommonMultiple(-4, 6) == 12)
        #expect(greatestCommonDivisor(Int.min, 12) == 4)
        #expect(greatestCommonDivisor(of: [-8]) == 8)
    }

    @Test
    func rangeIntersectionsAreSymmetric() {
        #expect((3...4).intersects(with: 1...8))
        #expect((1...8).intersects(with: 3...4))
        #expect(!(1...3).intersects(with: 4...8))
    }
}

@Test func iterationAppliesExactlyTheRequestedSteps() {
    #expect(iterate(from: 5, times: 0) { $0 * 2 } == 5)
    #expect(iterate(from: 5, times: 3) { $0 * 2 } == 40)
}

@Test func coordinatesFollowRowOrderAcrossRaggedRows() {
    let matches = ["", ".#.#", "#"].coordinates(of: "#")
    #expect(matches.elementsEqual([(1, 1), (3, 1), (0, 2)], by: ==))
}

@Test func equalityStopsAtTheFirstMismatch() {
    #expect([Int]().areSame())
    #expect([7].areSame())
    #expect([7, 7, 7].areSame())

    var inspected = 0
    let values = [7, 8, 7].lazy.map { value in
        inspected += 1
        return value
    }
    #expect(!values.areSame())
    #expect(inspected == 2)
}

@Test func integerDigitsUsePlaceValueInTheGivenRadix() {
    #expect(Int(digits: []) == 0)
    #expect(Int(digits: [0, 4, 0, 7]) == 407)
    #expect(Int(digits: [1, 0, 1, 1], radix: 2) == 11)
    #expect(UInt8(digits: [15, 15], radix: 16) == .max)
}

@Test func destructuringPreservesOptionalElementsAndChecksArity() throws {
    let (first, second) = try [nil, 2 as Int?].elements()
    #expect(first == nil)
    #expect(second == 2)

    #expect(throws: DestructuringError.notEnoughElements) {
        let _: (Int, Int, Int) = try [1, 2].elements()
    }
    #expect(throws: DestructuringError.tooManyElements) {
        let _: (Int, Int, Int, Int) = try [1, 2, 3, 4, 5].elements()
    }
}

@Test func projectedExtremaReadEachScoreOnceAndStopOnError() {
    enum Failure: Error { case unreadable }

    var inspected: [Int] = []
    func score(_ value: Int) throws(Failure) -> Int {
        inspected.append(value)
        guard value != 3 else { throw .unreadable }
        return -value
    }

    #expect([Int]().maxValue(of: \.self) == nil)
    #expect([4, 2, 8, 2].minValue(of: \.self) == 2)
    #expect(throws: Failure.unreadable) { try [4, 2, 3, 5].maxValue(of: score) }
    #expect(inspected == [4, 2, 3])
}
