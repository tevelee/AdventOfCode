import AoC_2024
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2024_Day23

extension Year2024 {
    struct Day23 {
        private let example: Input = """
        kh-tc
        qp-kh
        de-cg
        ka-co
        yn-aq
        qp-ub
        cg-tb
        vc-aq
        tb-ka
        wh-tc
        yn-cg
        kh-ub
        ta-co
        de-co
        tc-td
        tb-wq
        wh-td
        ta-ka
        td-qp
        aq-cg
        wq-ub
        ub-vc
        de-ta
        wq-aq
        wq-vc
        wh-yn
        ka-de
        kh-ta
        co-tc
        wh-qp
        tb-vc
        td-yn
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 7)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == "co,de,ka,ta")
        }

        @Test
        func equallyLargePartiesHaveAConsistentPassword() throws {
            let problem = try CurrentPuzzle("""
            ta-tb
            tb-tc
            tc-ta
            aa-ab
            ab-ac
            ac-aa
            """)
            #expect(problem.solvePart1() == 1)
            #expect(problem.solvePart2() == "aa,ab,ac")
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 1_366)
            #expect(problem.solvePart2() == "bs,cf,cn,gb,gk,jf,mp,qk,qo,st,ti,uc,xw")
        }
    }
}
