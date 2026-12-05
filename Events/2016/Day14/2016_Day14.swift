import Dispatch
import Synchronization
import Utils

public final class AoC_2016_Day14 {
    private let salt: [UInt8]
    public init(_ input: Input) throws { salt = Array(try input.wholeInput.trimmingCharacters(in: .whitespacesAndNewlines).utf8) }

    private static func digest(salt: [UInt8], index: Int, extraRounds: Int) -> [UInt8] {
        var digest = [UInt8](repeating: 0, count: 16), hexadecimal = [UInt8](repeating: 0, count: 32)
        PuzzleMD5.hash(salt + String(index).utf8, into: &digest)
        for _ in 0..<extraRounds {
            PuzzleMD5.hexadecimal(digest, into: &hexadecimal)
            PuzzleMD5.hash(hexadecimal, into: &digest)
        }
        PuzzleMD5.hexadecimal(digest, into: &hexadecimal)
        return hexadecimal
    }

    package func hash(at index: Int, extraRounds: Int) -> String {
        String(decoding: Self.digest(salt: salt, index: index, extraRounds: extraRounds), as: UTF8.self)
    }

    private struct Runs: Sendable {
        var firstTriple: UInt8?
        var quintuples: Set<UInt8> = []

        init(_ digits: [UInt8]) {
            var previous: UInt8?, length = 0
            for digit in digits {
                length = digit == previous ? length + 1 : 1
                if length == 3 && firstTriple == nil { firstTriple = digit }
                if length == 5 { quintuples.insert(digit) }
                previous = digit
            }
        }
    }

    private func keyIndex(_ requested: Int, extraRounds: Int) -> Int {
        guard requested > 0 else { return 0 }
        let salt = salt, blockSize = 64, blocks = 16
        var hashes: [Runs] = [], found = 0
        for index in 0... {
            if index + 1000 >= hashes.count {
                let start = hashes.count
                let batches = Mutex(Array(repeating: [Runs](), count: blocks))
                DispatchQueue.concurrentPerform(iterations: blocks) { block in
                    let first = start + block * blockSize
                    let runs = (first..<first + blockSize).map {
                        Runs(Self.digest(salt: salt, index: $0, extraRounds: extraRounds))
                    }
                    batches.withLock { $0[block] = runs }
                }
                batches.withLock { hashes.append(contentsOf: $0.joined()) }
            }
            if let digit = hashes[index].firstTriple,
               hashes[index + 1...index + 1000].contains(where: { $0.quintuples.contains(digit) }) {
                found += 1
                if found == requested { return index }
            }
        }
        preconditionFailure("Exhausted hash indices")
    }

    public func solvePart1(key: Int) -> Int { keyIndex(key, extraRounds: 0) }
    public func solvePart2(key: Int) -> Int { keyIndex(key, extraRounds: 2016) }
}
