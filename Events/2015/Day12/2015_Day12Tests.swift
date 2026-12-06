import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day12

extension Year2015 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day12 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle("[1,2,3]")
            #expect(problem.solvePart1() == 6)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle(#"{"a":{"b":4},"c":-1}"#)
            #expect(problem.solvePart1() == 3)
        }

        @Test
        func part2_intro1() throws {
            let problem = try CurrentPuzzle(#"[1,{"c":"red","b":2},3]"#)
            #expect(problem.solvePart2() == 4)
        }

        @Test
        func part2_intro2() throws {
            let problem = try CurrentPuzzle(#"{"d":"red","e":[1,2,3,4],"f":5}"#)
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func part2_intro3() throws {
            let problem = try CurrentPuzzle(#"[1,"red",5]"#)
            #expect(problem.solvePart2() == 6)
        }

        @Test
        func part1_object() throws {
            let problem = try CurrentPuzzle(#"{"a":2,"b":4}"#)
            #expect(problem.solvePart1() == 6)
        }

        @Test
        func part1_nestedArrays() throws {
            let problem = try CurrentPuzzle("[[[3]]]")
            #expect(problem.solvePart1() == 3)
        }

        @Test
        func part1_numbersCancelInArray() throws {
            let problem = try CurrentPuzzle(#"{"a":[-1,1]}"#)
            #expect(problem.solvePart1() == 0)
        }

        @Test
        func part1_numbersCancelAcrossObject() throws {
            let problem = try CurrentPuzzle(#"[-1,{"a":1}]"#)
            #expect(problem.solvePart1() == 0)
        }

        @Test
        func part1_emptyArray() throws {
            let problem = try CurrentPuzzle("[]")
            #expect(problem.solvePart1() == 0)
        }

        @Test
        func part1_emptyObject() throws {
            let problem = try CurrentPuzzle("{}")
            #expect(problem.solvePart1() == 0)
        }

        @Test
        func part2_plainArray() throws {
            let problem = try CurrentPuzzle("[1,2,3]")
            #expect(problem.solvePart2() == 6)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 119_433)
            #expect(problem.solvePart2() == 68_466)
        }
    }
}
