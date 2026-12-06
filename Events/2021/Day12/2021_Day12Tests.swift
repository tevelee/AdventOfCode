import AoC_2021
import Testing

private typealias CurrentPuzzle = AoC_2021_Day12

extension Year2021 {
    struct Day12 {
        private let smallExample: Input = """
        start-A
        start-b
        A-c
        A-b
        b-d
        A-end
        b-end
        """

        private let mediumExample: Input = """
        dc-end
        HN-start
        start-kj
        dc-start
        dc-HN
        LN-dc
        HN-end
        kj-sa
        kj-HN
        kj-dc
        """

        private let largeExample: Input = """
        fs-end
        he-DX
        fs-he
        start-DX
        pj-DX
        end-zg
        zg-sl
        zg-pj
        pj-he
        RW-he
        fs-DX
        pj-RW
        zg-RW
        start-pj
        he-WI
        zg-he
        pj-fs
        start-RW
        """

        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle(smallExample)
            #expect(problem.solvePart1() == 10)
        }

        @Test
        func part2_intro1() throws {
            let problem = try CurrentPuzzle(smallExample)
            #expect(problem.solvePart2() == 36)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle(mediumExample)
            #expect(problem.solvePart1() == 19)
        }

        @Test
        func part2_intro2() throws {
            let problem = try CurrentPuzzle(mediumExample)
            #expect(problem.solvePart2() == 103)
        }

        @Test
        func part1_intro3() throws {
            let problem = try CurrentPuzzle(largeExample)
            #expect(problem.solvePart1() == 226)
        }

        @Test
        func part2_intro3() throws {
            let problem = try CurrentPuzzle(largeExample)
            #expect(problem.solvePart2() == 3509)
        }

        @Test
        func revisitedSmallCaveCanStillLeadThroughALargeCave() {
            let problem = CurrentPuzzle("start-a\na-B\nB-end\na-end")
            #expect(problem.solvePart1() == 2)
            #expect(problem.solvePart2() == 4)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 3761)
            #expect(problem.solvePart2() == 99_138)
        }
    }
}
