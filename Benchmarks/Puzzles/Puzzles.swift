import Benchmark

let benchmarks: @Sendable () -> Void = {
    Benchmark.defaultConfiguration = .init(
        metrics: [.wallClock],
        warmupIterations: 2,
        maxDuration: .seconds(10),
        maxIterations: 20
    )
    register2015()
    register2016()
    register2017()
    register2018()
    register2019()
    register2020()
    register2021()
    register2022()
    register2023()
    register2024()
    register2025()
    register2026()
}
