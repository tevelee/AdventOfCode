import AoC_2021
import Testing

private typealias CurrentPuzzle = AoC_2021_Day11

extension Year2021 {
    struct Day11 {
        private let example: Input = """
        5483143223
        2745854711
        5264556173
        6141336146
        6357385478
        4167524645
        2176841721
        6882881134
        4846848554
        5283751526
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 1656)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 195)
        }

        @Test
        func step1() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.iterations { $0.count == 1 }.levels == """
            6594254334
            3856965822
            6375667284
            7252447257
            7468496589
            5278635756
            3287952832
            7993992245
            5957959665
            6394862637
            """)
        }

        @Test
        func step10() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.iterations { $0.count == 10 }.levels == """
            0481112976
            0031112009
            0041112504
            0081111406
            0099111306
            0093511233
            0442361130
            5532252350
            0532250600
            0032240000
            """)
        }

        @Test
        func step100() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.iterations { $0.count == 100 }.levels == """
            0397666866
            0749766918
            0053976933
            0004297822
            0004229892
            0053222877
            0532222966
            9322228966
            7922286866
            6789998766
            """)
        }

        @Test
        func step195() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.iterations { $0.count == 195 }.levels == """
            0000000000
            0000000000
            0000000000
            0000000000
            0000000000
            0000000000
            0000000000
            0000000000
            0000000000
            0000000000
            """)
        }

        @Test
        func zeroEnergyReachesItsFirstFlashOnStepTen() {
            let problem = CurrentPuzzle("0")
            #expect(problem.solvePart2() == 10)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 1683)
            #expect(problem.solvePart2() == 788)
        }
    }
}
