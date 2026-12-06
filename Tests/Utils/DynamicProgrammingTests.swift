import Graphs
import Testing
import Utils

private struct DynamicProgrammingTests {
    @Test
    func bothStrategiesEvaluateTheSameDiamond() {
        let dependencies = ["top": ["left", "right"], "left": ["base"], "right": ["base"]]
        var visits: [String: Int] = [:]
        func paths(_ state: String, _ pathsFrom: (String) -> Int) -> Int {
            visits[state, default: 0] += 1
            return dependencies[state]?.sum(of: pathsFrom) ?? 1
        }

        #expect(memoizedValue(for: "top", paths) == 2)
        #expect(visits == ["top": 1, "left": 1, "right": 1, "base": 1])

        visits.removeAll()
        let pathsByState = DictionaryPropertyMap(defaultValue: 0).tabulating(["base", "right", "left", "top"], paths)
        #expect(pathsByState["top"] == 2)
        #expect(pathsByState["missing"] == 0)
        #expect(visits == ["top": 1, "left": 1, "right": 1, "base": 1])
    }

    @Test
    func anUnsolvableStateIsCachedToo() {
        var attempts = 0
        let result: Int? = memoizedValue(for: 1) { state, value in
            if state == 0 {
                attempts += 1
                return nil
            }
            return value(0) ?? value(0)
        }
        #expect(result == nil)
        #expect(attempts == 1)
    }
}
