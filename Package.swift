// swift-tools-version: 6.0

import Foundation
import PackageDescription

private let asyncAlgorithms = Target.Dependency.product(name: "AsyncAlgorithms", package: "swift-async-algorithms")
private let lapack: [SwiftSetting] = [.swiftLanguageMode(.v6), .define("ACCELERATE_NEW_LAPACK")]

private func dayDirectory(_ day: Int) -> String {
    String(format: "Day%02d", day)
}

private func event(
    _ year: Int,
    through lastDay: Int,
    dependencies: [Target.Dependency] = ["Utils"],
    additionalSources: [String] = [],
    exclude: [String] = [],
    swiftSettings: [SwiftSetting]? = [.swiftLanguageMode(.v6)]
) -> [Target] {
    let path = "Events/\(year)"
    let eventDirectory = URL(fileURLWithPath: #filePath).deletingLastPathComponent().appendingPathComponent(path)
    let days = (1...lastDay).map(dayDirectory)
    let solutions = days.map { "\($0)/\($0).swift" } + additionalSources
    let tests = days.map { "\($0)/\($0)Tests.swift" }
    let inputs = (1...(year < 2025 ? 25 : 12)).map { "\(dayDirectory($0))/\(year)_day\($0).txt" }
    let statements = days.flatMap { ["\($0)/Part1.md", "\($0)/Part2.md"] }.filter {
        FileManager.default.fileExists(atPath: eventDirectory.appendingPathComponent($0).path)
    }

    return [
        .target(
            name: "AoC-\(year)",
            dependencies: dependencies,
            path: path,
            exclude: exclude + statements + inputs + tests + ["TestSupport"],
            sources: solutions,
            swiftSettings: swiftSettings
        ),
        .testTarget(
            name: "AoC-\(year)-Tests",
            dependencies: [.target(name: "AoC-\(year)")],
            path: path,
            exclude: exclude + statements + solutions,
            sources: tests + ["TestSupport"],
            resources: inputs.map { .copy($0) },
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
    ]
}


let package = Package(
    name: "AdventOfCode",
    platforms: [
        .macOS(.v15),
        .iOS(.v18)
    ],
    products: [
        .executable(name: "FetchEvents", targets: ["FetchEvents"]),
        .library(name: "AoC_2023", targets: ["AoC-2023"])
    ],
    dependencies: [
         .package(url: "https://github.com/apple/swift-algorithms.git", from: "1.2.0"),
         .package(url: "https://github.com/apple/swift-async-algorithms.git", from: "1.0.0"),
         .package(url: "https://github.com/apple/swift-argument-parser.git", from: "1.2.0"),
         .package(url: "https://github.com/apple/swift-collections.git", from: "1.0.0"),
         .package(url: "https://github.com/scinfu/SwiftSoup.git", from: "2.4.3"),
         .package(url: "https://github.com/tevelee/swift-graphs.git", from: "0.4.4")
    ],
    targets: [
        event(2026, through: 6, dependencies: ["Utils", asyncAlgorithms, .product(name: "Graphs", package: "swift-graphs")], additionalSources: ["AoC-2026.swift"]),
    ].flatMap { $0 } + [
        .target(
            name: "AoC-2025",
            dependencies: [
                .target(name: "Utils"),
                .product(name: "AsyncAlgorithms", package: "swift-async-algorithms"),
            ],
            path: "Sources/2025",
            exclude: ["Tasks"]
        ),
        .testTarget(
            name: "AoC-2025-Tests",
            dependencies: ["AoC-2025"],
            path: "Tests/2025",
            resources: (1...12).map { .copy("Resources/2025_day\($0).txt") },
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),

        .target(
            name: "AoC-2024",
            dependencies: [
                .target(name: "Utils"),
                .product(name: "AsyncAlgorithms", package: "swift-async-algorithms"),
            ],
            path: "Sources/2024",
            exclude: ["Tasks"],
            swiftSettings: [.swiftLanguageMode(.v6), .define("ACCELERATE_NEW_LAPACK")]
        ),
        .testTarget(
            name: "AoC-2024-Tests",
            dependencies: ["AoC-2024"],
            path: "Tests/2024",
            resources: (1...25).map { .copy("Resources/2024_day\($0).txt") },
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),

        .target(
            name: "AoC-2023",
            dependencies: [
                .target(name: "Utils"),
                .product(name: "AsyncAlgorithms", package: "swift-async-algorithms"),
            ],
            path: "Sources/2023",
            exclude: ["Tasks"],
            swiftSettings: [.swiftLanguageMode(.v6), .define("ACCELERATE_NEW_LAPACK")]
        ),
        .testTarget(
            name: "AoC-2023-Tests",
            dependencies: ["AoC-2023"],
            path: "Tests/2023",
            resources: (1...25).map { .copy("Resources/2023_day\($0).txt") },
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),

        .target(
            name: "AoC-2022",
            dependencies: [
                .target(name: "Utils"),
                .product(name: "AsyncAlgorithms", package: "swift-async-algorithms"),
            ],
            path: "Sources/2022",
            exclude: ["Tasks"],
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
        .testTarget(
            name: "AoC-2022-Tests",
            dependencies: ["AoC-2022"],
            path: "Tests/2022",
            resources: (1...25).map { .copy("Resources/2022_day\($0).txt") },
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),

        .target(
            name: "AoC-2021",
            dependencies: [
                .target(name: "Utils"),
                .product(name: "AsyncAlgorithms", package: "swift-async-algorithms"),
            ],
            path: "Sources/2021",
            exclude: ["Tasks"],
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
        .testTarget(
            name: "AoC-2021-Tests",
            dependencies: ["AoC-2021"],
            path: "Tests/2021",
            resources: (1...25).map { .copy("Resources/2021_day\($0).txt") },
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),

        .target(
            name: "AoC-2020",
            dependencies: [
                .target(name: "Utils"),
                .product(name: "AsyncAlgorithms", package: "swift-async-algorithms"),
            ],
            path: "Sources/2020",
            exclude: ["Tasks"],
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
        .testTarget(
            name: "AoC-2020-Tests",
            dependencies: ["AoC-2020"],
            path: "Tests/2020",
            resources: (1...25).map { .copy("Resources/2020_day\($0).txt") },
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),

        .target(
            name: "AoC-2019",
            dependencies: ["Utils"],
            path: "Sources/2019",
            exclude: ["Tasks"],
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
        .testTarget(
            name: "AoC-2019-Tests",
            dependencies: ["AoC-2019"],
            path: "Tests/2019",
            resources: (1...25).map { .copy("Resources/2019_day\($0).txt") },
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),

        .target(
            name: "AoC-2018",
            dependencies: ["Utils"],
            path: "Sources/2018",
            exclude: ["Tasks"],
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
        .testTarget(
            name: "AoC-2018-Tests",
            dependencies: ["AoC-2018"],
            path: "Tests/2018",
            resources: (1...25).map { .copy("Resources/2018_day\($0).txt") },
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),

        .target(
            name: "AoC-2017",
            dependencies: ["Utils"],
            path: "Sources/2017",
            exclude: ["Tasks"],
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
        .testTarget(
            name: "AoC-2017-Tests",
            dependencies: ["AoC-2017"],
            path: "Tests/2017",
            resources: (1...25).map { .copy("Resources/2017_day\($0).txt") },
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),

        .target(
            name: "AoC-2016",
            dependencies: ["Utils"],
            path: "Sources/2016",
            exclude: ["Tasks"],
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
        .testTarget(
            name: "AoC-2016-Tests",
            dependencies: ["AoC-2016"],
            path: "Tests/2016",
            resources: (1...25).map { .copy("Resources/2016_day\($0).txt") },
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),

        .target(
            name: "AoC-2015",
            dependencies: ["Utils"],
            path: "Sources/2015",
            exclude: ["Tasks"],
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
        .testTarget(
            name: "AoC-2015-Tests",
            dependencies: ["AoC-2015"],
            path: "Tests/2015",
            resources: (1...25).map { .copy("Resources/2015_day\($0).txt") },
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),

        .target(
            name: "Utils",
            dependencies: [
                .product(name: "Algorithms", package: "swift-algorithms"),
                .product(name: "AsyncAlgorithms", package: "swift-async-algorithms"),
                .product(name: "Collections", package: "swift-collections"),
                .product(name: "Graphs", package: "swift-graphs"),
            ],
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
        .testTarget(
            name: "Utils-Tests",
            dependencies: ["Utils"],
            path: "Tests/Utils",
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),

        .executableTarget(
            name: "FetchEvents",
            dependencies: [
                .product(name: "SwiftSoup", package: "SwiftSoup"),
                .product(name: "ArgumentParser", package: "swift-argument-parser"),
            ],
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
    ]
)
