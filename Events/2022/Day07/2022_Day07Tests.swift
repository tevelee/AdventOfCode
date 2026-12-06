import AoC_2022
import Testing

private typealias CurrentPuzzle = AoC_2022_Day7

extension Year2022 {
    struct Day7 {
        private let example: Input = """
        $ cd /
        $ ls
        dir a
        14848514 b.txt
        8504156 c.dat
        dir d
        $ cd a
        $ ls
        dir e
        29116 f
        2557 g
        62596 h.lst
        $ cd e
        $ ls
        584 i
        $ cd ..
        $ cd ..
        $ cd d
        $ ls
        4060174 j
        8033020 d.log
        5626152 d.ext
        7214296 k
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 95_437)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 24_933_642)
        }

        @Test
        func directoryFreesExactlyEnoughSpace() throws {
            let problem = try CurrentPuzzle("""
            $ cd /
            $ ls
            40000000 disk image
            dir backup
            $ cd backup
            $ ls
            50 archive
            $ ls
            50 archive
            """)
            #expect(problem.solvePart1() == 50)
            #expect(problem.solvePart2() == 50)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 1_334_506)
            #expect(problem.solvePart2() == 7_421_137)
        }
    }
}
