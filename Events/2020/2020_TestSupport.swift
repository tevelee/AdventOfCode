import AoC_2020
import XCTest

func url(for fileName: String, fileExtension: String = "txt") throws -> URL {
    try XCTUnwrap(Bundle.module.url(forResource: fileName, withExtension: fileExtension))
}
