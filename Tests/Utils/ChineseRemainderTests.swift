import Testing
import Utils

private struct ChineseRemainderTests {
    @Test
    func compatibleCyclesCanShareAFactor() {
        #expect(chineseRemainder([(2, 4), (0, 6)]) == 6)
        #expect(chineseRemainder([(1, 4), (0, 6)]) == nil)
    }

    @Test
    func aLargePeriodCanStillHaveASmallSolution() {
        #expect(chineseRemainder([(1, Int.max), (1, Int.max - 1), (1, 5)]) == 1)
        #expect(chineseRemainder([(1, Int.max), (1, Int.max - 1), (2, 5)]) == nil)
    }
}
