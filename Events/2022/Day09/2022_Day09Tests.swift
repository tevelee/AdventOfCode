import AoC_2022
import Testing

private typealias CurrentPuzzle = AoC_2022_Day9

extension Year2022 {
    struct Day9 {
        private let shortExample: Input = """
        R 4
        U 4
        L 3
        D 1
        R 4
        D 1
        L 5
        R 2
        """

        private let longExample: Input = """
        R 5
        U 8
        L 8
        D 3
        R 17
        D 10
        L 25
        U 20
        """

        @Test
        func part1_intro1() async throws {
            let problem = CurrentPuzzle(shortExample)
            #expect(try await problem.solvePart1() == 13)
        }

        @Test
        func part2_intro1() async throws {
            let problem = CurrentPuzzle(shortExample)
            #expect(try await problem.solvePart2() == 1)
        }

        @Test
        func part1_intro2() async throws {
            let problem = CurrentPuzzle(longExample)
            #expect(try await problem.solvePart1() == 88)
        }

        @Test
        func part2_intro2() async throws {
            let problem = CurrentPuzzle(longExample)
            #expect(try await problem.solvePart2() == 36)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 5960)
            #expect(try await problem.solvePart2() == 2327)
        }
    }
}
