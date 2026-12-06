import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day6

extension Year2020 {
    struct Day6 {
        private let example: Input = """
        abc

        a
        b
        c

        ab
        ac

        a
        a
        a
        a

        b
        """

        @Test
        func sixDistinctAnswers() throws {
            let problem = try CurrentPuzzle("""
            abcx
            abcy
            abcz
            """)
            #expect(problem.solvePart1() == 6)
        }

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 11)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 6)
        }

        @Test
        func onePersonWithThreeAnswers() throws {
            let problem = try CurrentPuzzle("abc")
            #expect(problem.solvePart1() == 3)
            #expect(problem.solvePart2() == 3)
        }

        @Test
        func threePeopleWithDifferentAnswers() throws {
            let problem = try CurrentPuzzle("a\nb\nc")
            #expect(problem.solvePart1() == 3)
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func twoPeopleWithOneCommonAnswer() throws {
            let problem = try CurrentPuzzle("ab\nac")
            #expect(problem.solvePart1() == 3)
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func fourPeopleWithTheSameAnswer() throws {
            let problem = try CurrentPuzzle("a\na\na\na")
            #expect(problem.solvePart1() == 1)
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func onePersonWithOneAnswer() throws {
            let problem = try CurrentPuzzle("b")
            #expect(problem.solvePart1() == 1)
            #expect(problem.solvePart2() == 1)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 6782)
            #expect(problem.solvePart2() == 3596)
        }
    }
}
