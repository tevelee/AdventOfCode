import Utils

public final class AoC_2024_Day9: Puzzle {
    private let files: [File]
    private let gaps: [Range<Int>]

    public init(_ input: Input) throws {
        var files: [File] = []
        var gaps: [Range<Int>] = []
        var position = 0
        for (index, length) in try input.wholeInput.compactMap(\.wholeNumberValue).enumerated() {
            let blocks = position..<(position + length)
            position = blocks.upperBound
            guard !blocks.isEmpty else { continue }
            if index.isMultiple(of: 2) {
                files.append(File(id: index / 2, blocks: blocks))
            } else if let last = gaps.last, last.upperBound == blocks.lowerBound {
                // A zero-length file can leave two stretches of free space adjacent.
                gaps[gaps.count - 1] = last.lowerBound..<blocks.upperBound
            } else {
                gaps.append(blocks)
            }
        }
        self.files = files
        self.gaps = gaps
    }

    public func solvePart1() -> Int {
        var checksum = files.sum { $0.checksum(in: $0.blocks) }
        var gaps = gaps
        var nextGap = gaps.startIndex
        for file in files.reversed() {
            var end = file.blocks.upperBound
            while end > file.blocks.lowerBound {
                guard nextGap < gaps.endIndex, gaps[nextGap].lowerBound < file.blocks.lowerBound else { return checksum }
                let gap = gaps[nextGap]
                let count = min(gap.count, end - file.blocks.lowerBound)
                checksum -= file.checksum(in: (end - count)..<end)
                checksum += file.checksum(in: gap.prefix(count))
                end -= count
                gaps[nextGap] = gap.dropFirst(count)
                if gaps[nextGap].isEmpty { nextGap += 1 }
            }
        }
        return checksum
    }

    public func solvePart2() -> Int {
        var gaps = gaps
        // Gaps only shrink. Each file size can resume where it last found a fit.
        let largestFile = files.lazy.map { $0.blocks.count }.max() ?? 0
        var firstCandidateGapBySize = Array(repeating: gaps.startIndex, count: largestFile + 1)
        var checksum = 0
        for file in files.reversed() {
            let size = file.blocks.count
            var index = firstCandidateGapBySize[size]
            while index < gaps.endIndex && gaps[index].count < size { index += 1 }
            firstCandidateGapBySize[size] = index

            if index < gaps.endIndex, gaps[index].lowerBound < file.blocks.lowerBound {
                checksum += file.checksum(in: gaps[index].prefix(size))
                gaps[index] = gaps[index].dropFirst(size)
            } else {
                checksum += file.checksum(in: file.blocks)
            }
        }
        return checksum
    }
}

private struct File {
    let id: Int
    let blocks: Range<Int>

    func checksum(in blocks: Range<Int>) -> Int {
        let sumOfPositions = blocks.count * (blocks.lowerBound + blocks.upperBound - 1) / 2
        return id * sumOfPositions
    }
}
