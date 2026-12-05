import Testing
import Utils

private struct IntegerArithmetic {
    @Test
    func integerPowers() {
        #expect(pow(5, base: 0) == 0)
        #expect(pow(0, base: 7) == 1)
        #expect(pow(7, base: -3) == -2_187)
        #expect(pow(63, base: -2) == Int.min)
    }
}
