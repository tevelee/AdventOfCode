import Utils

public final class AoC_2022_Day7: Puzzle {
    private let directorySizes: [Int]
    private let usedSpace: Int

    public init(_ input: Input) throws {
        let root = Directory()
        var path = [root]
        for line in try input.wholeInput.lines {
            let current = path.last!
            switch line {
                case "$ cd /": path = [root]
                case "$ cd ..": if path.count > 1 { path.removeLast() }
                case "$ ls": break
                default:
                    if line.hasPrefix("$ cd ") {
                        path.append(current.directory(named: String(line.dropFirst(5))))
                    } else if line.hasPrefix("dir ") {
                        _ = current.directory(named: String(line.dropFirst(4)))
                    } else {
                        let fields = line.split(separator: " ", maxSplits: 1)
                        guard fields.count == 2, let size = Int(fields[0]) else { throw ParseError() }
                        current.files[String(fields[1])] = size
                    }
            }
        }
        var sizes: [Int] = []
        usedSpace = root.collectSizes(into: &sizes)
        directorySizes = sizes
    }

    public func solvePart1() -> Int {
        directorySizes.filter { $0 <= 100_000 }.sum()
    }

    public func solvePart2() -> Int {
        let diskCapacity = 70_000_000
        let requiredFreeSpace = 30_000_000
        let spaceToFree = usedSpace - (diskCapacity - requiredFreeSpace)
        return directorySizes.lazy.filter { $0 >= spaceToFree }.min() ?? 0
    }
}

private final class Directory {
    var files: [String: Int] = [:]
    private var children: [String: Directory] = [:]

    func directory(named name: String) -> Directory {
        if let existing = children[name] { return existing }
        let directory = Directory()
        children[name] = directory
        return directory
    }

    func collectSizes(into sizes: inout [Int]) -> Int {
        let size = files.values.sum() + children.values.sum { $0.collectSizes(into: &sizes) }
        sizes.append(size)
        return size
    }
}
