import AoC_2022
import Testing

private typealias CurrentPuzzle = AoC_2022_Day16

extension Year2022 {
    struct Day16 {
        private let example: Input = """
        Valve AA has flow rate=0; tunnels lead to valves DD, II, BB
        Valve BB has flow rate=13; tunnels lead to valves CC, AA
        Valve CC has flow rate=2; tunnels lead to valves DD, BB
        Valve DD has flow rate=20; tunnels lead to valves CC, AA, EE
        Valve EE has flow rate=3; tunnels lead to valves FF, DD
        Valve FF has flow rate=0; tunnels lead to valves EE, GG
        Valve GG has flow rate=0; tunnels lead to valves FF, HH
        Valve HH has flow rate=22; tunnel leads to valve GG
        Valve II has flow rate=0; tunnels lead to valves AA, JJ
        Valve JJ has flow rate=21; tunnel leads to valve II
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 1651)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 1707)
        }

        @Test
        func onlyReachableValvesCanBeOpened() throws {
            let problem = try CurrentPuzzle("""
            Valve AA has flow rate=3; tunnel leads to valve BB
            Valve BB has flow rate=0; tunnel leads to valve AA
            Valve CC has flow rate=10; tunnel leads to valve CC
            """)
            #expect(problem.solvePart1() == 29 * 3)
            #expect(problem.solvePart2() == 25 * 3)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 1638)
            #expect(problem.solvePart2() == 2400)
        }
    }
}
