import Testing
import Utils

private struct MemoizationTests {
    @Test
    func recursiveCallsAndLaterRootsShareResults() {
        var evaluated: [Int] = []
        let triangular: (Int) -> Int = memoize(recursive: { n, sum in
            evaluated.append(n)
            return n == 0 ? 0 : n + sum(n - 1)
        })

        #expect(triangular(2) == 3)
        #expect(triangular(3) == 6)
        #expect(triangular(2) == 3)
        #expect(evaluated == [2, 1, 0, 3])
    }

    @Test
    func releasingTheFunctionReleasesItsCachedValues() {
        final class Value {}
        weak var cached: Value?
        do {
            let lookup: (Int) -> Value = memoize(recursive: { n, lookup in
                n == 0 ? Value() : lookup(n - 1)
            })
            cached = lookup(2)
            #expect(lookup(0) === cached)
        }
        #expect(cached == nil)
    }
}
