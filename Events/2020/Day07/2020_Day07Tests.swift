import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day7

extension Year2020 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day7 {
        private let example: Input = """
        light red bags contain 1 bright white bag, 2 muted yellow bags.
        dark orange bags contain 3 bright white bags, 4 muted yellow bags.
        bright white bags contain 1 shiny gold bag.
        muted yellow bags contain 2 shiny gold bags, 9 faded blue bags.
        shiny gold bags contain 1 dark olive bag, 2 vibrant plum bags.
        dark olive bags contain 3 faded blue bags, 4 dotted black bags.
        vibrant plum bags contain 5 faded blue bags, 6 dotted black bags.
        faded blue bags contain no other bags.
        dotted black bags contain no other bags.
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 4)
        }

        @Test
        func part2_intro1() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 32)
        }

        @Test
        func part2_intro2() throws {
            let problem = try CurrentPuzzle("""
            shiny gold bags contain 2 dark red bags.
            dark red bags contain 2 dark orange bags.
            dark orange bags contain 2 dark yellow bags.
            dark yellow bags contain 2 dark green bags.
            dark green bags contain 2 dark blue bags.
            dark blue bags contain 2 dark violet bags.
            dark violet bags contain no other bags.
            """)
            #expect(problem.solvePart2() == 126)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 226)
            #expect(problem.solvePart2() == 9569)
        }
    }
}
