import Testing
import Utils

private struct UniqueAssignmentTests {
    @Test
    func forcedChoicesPropagateAcrossKeys() {
        let choices: [String: Set<Int>] = ["row": [0, 1, 2], "class": [1, 2], "seat": [2]]
        #expect(choices.uniqueAssignment() == ["row": 0, "class": 1, "seat": 2])
    }

    @Test
    func ambiguousAndConflictingChoicesHaveNoUniqueAssignment() {
        let ambiguous: [String: Set<Int>] = ["a": [1, 2], "b": [1, 2]]
        let conflicting: [String: Set<Int>] = ["a": [1], "b": [1]]
        #expect(ambiguous.uniqueAssignment() == nil)
        #expect(conflicting.uniqueAssignment() == nil)
    }
}
