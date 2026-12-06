import Testing
import Utils

private struct EventScheduleTests {
    @Test func intersectionMatchesAnIndependentTimeline() {
        for p in 1...8 {
            for q in 1...8 {
                let leftCycle = (4..<(4 + p)).filter { !$0.isMultiple(of: 3) }
                let left = EventSchedule(hits: [0, 3] + leftCycle, repeatingFrom: 4, period: p)
                let right = EventSchedule(hits: [1, 3, 5, 6, 6 + q - 1], repeatingFrom: 6, period: q)
                let both = left.intersection(right)
                let expected = (0..<100).filter { t in
                    let a = t < 4 ? [0, 3].contains(t) : !(4 + (t - 4) % p).isMultiple(of: 3)
                    let b = t < 6 ? [1, 3, 5].contains(t) : [0, q - 1].contains((t - 6) % q)
                    return a && b
                }
                #expect(Array(both.events(in: 0..<100)) == expected)
                #expect(both.first(onOrAfter: 7) == expected.first { $0 >= 7 })
            }
        }
    }

    @Test func sparseCyclesMeetWithoutWalkingTheirCommonPeriod() {
        let a = EventSchedule(hits: [1_000_002], period: 1_000_003)
        let b = EventSchedule(hits: [1_000_032], period: 1_000_033)
        #expect(a.intersection(b).first(onOrAfter: 0) == 1_000_003 * 1_000_033 - 1)
    }

    @Test func finiteOrIncompatibleSchedulesHaveNoLaterMeeting() {
        let even = EventSchedule(hits: [0], period: 2)
        let odd = EventSchedule(hits: [1], period: 2)
        #expect(even.intersection(odd).first(onOrAfter: 0) == nil)
        let finite = EventSchedule(hits: [2, 4], repeatingFrom: 5, period: 3)
        #expect(Array(even.intersection(finite).events(in: 0..<100)) == [2, 4])
        #expect(even.first(onOrAfter: Int.max) == nil)
    }
}
