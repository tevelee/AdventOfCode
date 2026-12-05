import CommonCrypto
import Dispatch
import Synchronization

/// The older Advent puzzles use MD5 and lowercase hexadecimal digits as puzzle rules.
package enum PuzzleMD5 {
    package static func hexadecimalDigit(_ nibble: UInt8) -> UInt8 {
        nibble < 10 ? UInt8(ascii: "0") + nibble : UInt8(ascii: "a") + (nibble - 10)
    }

    @inlinable package static func hash(_ message: [UInt8], into digest: inout [UInt8]) {
        precondition(digest.count == 16)
        message.withUnsafeBytes { bytes in
            _ = CC_MD5(bytes.baseAddress, CC_LONG(bytes.count), &digest)
        }
    }

    package static func hexadecimal(_ digest: [UInt8], into digits: inout [UInt8]) {
        precondition(digits.count == 2 * digest.count)
        for index in digest.indices {
            let byte = digest[index]
            digits[2 * index] = hexadecimalDigit(byte >> 4)
            digits[2 * index + 1] = hexadecimalDigit(byte & 15)
        }
    }
}

extension PuzzleMD5 {
    package struct Hit: Sendable {
        package let index: Int
        package let sixth, seventh: UInt8
    }

    /// Hash independent blocks concurrently, then return their qualifying nonces in order.
    package static func leadingZeroHits(prefix: [UInt8], in range: Range<Int>) -> [Hit] {
        let blockSize = 8192
        let blocks = (range.count + blockSize - 1) / blockSize
        let results = Mutex(Array(repeating: [Hit](), count: blocks))
        DispatchQueue.concurrentPerform(iterations: blocks) { block in
            let begin = range.lowerBound + block * blockSize
            var message: [UInt8] = prefix + String(begin).utf8
            var digest = [UInt8](repeating: 0, count: 16), hits: [Hit] = []
            for index in begin..<min(begin + blockSize, range.upperBound) {
                hash(message, into: &digest)
                if digest[0] == 0, digest[1] == 0, digest[2] < 16 {
                    hits.append(Hit(index: index, sixth: digest[2], seventh: digest[3] >> 4))
                }
                incrementDecimalSuffix(of: &message, startingAt: prefix.count)
            }
            results.withLock { $0[block] = hits }
        }
        return results.withLock { Array($0.joined()) }
    }

    private static func incrementDecimalSuffix(of message: inout [UInt8], startingAt start: Int) {
        for index in (start..<message.count).reversed() {
            if message[index] < UInt8(ascii: "9") {
                message[index] += 1
                return
            }
            message[index] = UInt8(ascii: "0")
        }
        message.insert(UInt8(ascii: "1"), at: start)
    }
}
